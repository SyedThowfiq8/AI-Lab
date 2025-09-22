from flask import Flask, render_template, request, redirect, url_for
from pyswip import Prolog
from flask import  jsonify


app = Flask(__name__)
prolog = Prolog()
prolog.consult("recipes.pl")  # load KB

# Load dynamic facts if exist; create if missing
try:
    prolog.consult("recipes_data.pl")
except Exception:
    open("recipes_data.pl", "a").close()  # create if missing

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/recommend", methods=["POST"])
def recommend():
    cuisine = request.form.get("cuisine")
    diet = request.form.get("diet")
    results = []

    if diet:
        query = f"recommend_recursive('{cuisine}', '{diet}', R)"
    else:
        query = f"recommend_recursive('{cuisine}', _, R)"

    for sol in prolog.query(query):
        results.append(str(sol["R"]))

    results = list(dict.fromkeys(results))  # remove duplicates
    return render_template("results.html", results=results, cuisine=cuisine, diet=diet,ingredients=get_all_ingredients())

# ========================
# Dynamic Knowledge Base API
# ========================

@app.route("/add_recipe", methods=["GET", "POST"])
def add_recipe():
    if request.method == "POST":
        name = request.form["name"].strip()
        cuisine = request.form["cuisine"].strip()
        difficulty = request.form["difficulty"].strip()
        ingredients = [i.strip() for i in request.form["ingredients"].split(",")]
        diets = [d.strip() for d in request.form.getlist("diets")]

        # Prolog-safe formatting with quotes around atoms
        ingredients_str = "[" + ",".join(map(str, ingredients)) + "]"
        diets_str = "[" + ",".join(map(str, diets)) + "]"
        fact_str = f"recipe('{name}', '{cuisine}', '{difficulty}', {ingredients_str}, {diets_str})"

        # Assert dynamically
        list(prolog.query(f"assertz({fact_str})"))

        # Persist addition by appending to recipes_data.pl
        with open("recipes_data.pl", "a") as f:
            f.write(fact_str + ".\n")

        return redirect(url_for("home"))
    return render_template("add_recipe.html")
    
# Delete recipe with persistence
@app.route("/delete_recipe", methods=["GET", "POST"])
def delete_recipe():
    if request.method == "POST":
        del_name = request.form.get("name")

        # Retract from Prolog memory
        query = f"retractall(recipe('{del_name}', _, _, _, _))"
        list(prolog.query(query))

        # Update persistence file removing deleted recipe
        try:
            with open("recipes_data.pl", "r") as f:
                lines = f.readlines()
        except FileNotFoundError:
            lines = []

        # Remove lines matching deleted recipe
        lines = [line for line in lines if not line.startswith(f"recipe('{del_name}'")]

        # Rewrite file
        with open("recipes_data.pl", "w") as f:
            f.writelines(lines)

        return redirect(url_for("home"))

    # Load currently dynamic recipes from persistence file for deletion dropdown
    recipes = []
    try:
        with open("recipes_data.pl", "r") as f:
            for line in f:
                line = line.strip()
                if line.startswith("recipe('"):
                    start = line.find("'") + 1
                    end = line.find("'", start)
                    name = line[start:end]
                    recipes.append(name)
    except FileNotFoundError:
        pass

    return render_template("delete_recipe.html", recipes=recipes)




    # ========================
# List Operations
# ========================
@app.route("/list_recipes")
def list_recipes():
    recipes = [str(sol["Name"]) for sol in prolog.query("all_recipes(_, Name)")]
    total = count_recipes()
    return render_template("list_recipes.html", recipes=recipes,total=total)

@app.route("/sort_recipes")
def sort_recipes():
    recipes = sorted([str(sol["Name"]) for sol in prolog.query("all_recipes(_, Name)")])
    return render_template("list_recipes.html", recipes=recipes, sorted=True)

@app.route("/filter_by_ingredient", methods=["GET", "POST"])
def filter_by_ingredient():
    filtered = []
    ingredient = ""
    if request.method == "POST":
        ingredient = request.form.get("ingredient")
        query = f"recommend_by_ingredient(_, '{ingredient}', R)"
        for sol in prolog.query(query):
            filtered.append(str(sol["R"]))
        filtered = list(dict.fromkeys(filtered))
    return render_template("filter_ingredient.html", results=filtered, ingredient=ingredient)
@app.route('/exclude_ingredient', methods=['GET'])
def exclude_ingredient():
    cuisine = request.args.get('cuisine')       # e.g., 'indian'
    exclude = request.args.get('ingredient')    # e.g., 'rice'
    

    # wrap strings in quotes for Prolog
    query = f"recipes_without_ingredient({cuisine}, {exclude}, Recipe, IngredientsWithout)"

    results = []
    for sol in prolog.query(query):
        results.append({
            'recipe': str(sol['Recipe']),
            'cuisine': cuisine,  # ✅ add cuisine
            'ingredients': [str(i) for i in sol['IngredientsWithout']]
             })

    # Render HTML instead of returning JSON
    return render_template("exclude.html", results=results, excluded=exclude)

def get_all_ingredients():
    ingredients = set()
    for sol in prolog.query("recipe(_, _, _, Ingredients, _)"):
        for ing in sol["Ingredients"]:
            ingredients.add(ing)
    return sorted(list(ingredients))


def count_recipes():
    results = list(prolog.query("count_recipes(Count)"))
    total = results[0]['Count'] if results else 0
    return total

@app.route('/recipes')
def recipes():
    recipes = [str(sol["Name"]) for sol in prolog.query("all_recipes(_, Name)")]
    return render_template('recipes.html', recipes=recipes)
    
@app.route('/recipe_guide/<recipe_name>/<int:step>')
def recipe_guide(recipe_name, step):
    # Query Prolog for all steps explicitly retrieved by your new predicate
    steps_result = list(prolog.query(f"recipe_steps({recipe_name}, Steps)"))
    steps = steps_result[0]['Steps'] if steps_result else []
    
    if not steps:
        step = 0
        step_desc = "No steps found."
        prev_step = None
        next_step = None
    else:
        step = max(1, min(step, len(steps)))
        step_desc = steps[step - 1]
        prev_step = step - 1 if step > 1 else None
        next_step = step + 1 if step < len(steps) else None

    return render_template('recipe_guide.html',
                           recipe=recipe_name.capitalize(),
                           step=step,
                           step_desc=step_desc,
                           prev_step=prev_step,
                           next_step=next_step)

@app.route('/recipe/<recipe_name>')
def recipe_detail(recipe_name):
    # Get cooking steps
    steps_result = list(prolog.query(f"recipe_steps({recipe_name}, Steps)"))
    steps = steps_result[0]['Steps'] if steps_result else []

    # Get nutritional info
    nutrition_result = list(prolog.query(f"recipe_nutrition({recipe_name}, Calories, Protein, Fat)"))
    if nutrition_result:
        nutrition = nutrition_result[0]
        calories = round(nutrition['Calories'], 1)
        protein = round(nutrition['Protein'], 1)
        fat = round(nutrition['Fat'], 1)
    else:
        calories = protein = fat = 'N/A'

    return render_template('recipe_detail.html',
                           recipe=recipe_name.capitalize(),
                           steps=steps,
                           calories=calories,
                           protein=protein,
                           fat=fat)       

SUBCAT_PREDICATES = [
    'baking_method', 'pan_type', 'cooking_method', 'rolling_method',
    'broth_type', 'sauce_type', 'filling_type', 'addition', 'type'
]

def get_all_dishes():
    return sorted(set(r["Dish"] for r in prolog.query("recipe(Dish,_,_,_,_)")))

def get_subcategory_types(dish):
    return [pred for pred in SUBCAT_PREDICATES if list(prolog.query(f"{pred}({dish},_,_)"))]

def get_methods_for_subcategory(dish, subcat):
    return sorted(set(r["Method"] for r in prolog.query(f"{subcat}({dish},Method,_)")))

def get_variations_for_method(dish, subcat, method):
    return [
        {"name": r["Var"], "rating": None}  # No fixed rating, user will input
        for r in prolog.query(f"{subcat}({dish},{method},Var)")
    ]

@app.route('/astar', methods=['GET', 'POST'])
def astar_page():
    dishes = get_all_dishes()
    selected_dish = request.form.get('dish')
    subcats = get_subcategory_types(selected_dish) if selected_dish else []
    selected_subcat = request.form.get('subcat')
    methods = get_methods_for_subcategory(selected_dish, selected_subcat) if selected_subcat else []
    selected_method = request.form.get('method')
    variations = get_variations_for_method(selected_dish, selected_subcat, selected_method) if selected_method else []
    result = None
    selected_var = request.form.get('variation')
    user_rating = request.form.get('user_rating')

    if selected_var and user_rating:
        try:
            rating = int(user_rating)
            if 1 <= rating <= 5:
                g = 0
                h = 6 - rating
                f = g + h
                result = {
                    "recipe": selected_var,
                    "rating": rating,
                    "g": g,
                    "h": h,
                    "f": f
                }
            else:
                result = {"error": "Rating must be between 1 and 5."}
        except ValueError:
            result = {"error": "Invalid rating value."}

    return render_template(
        "astar.html",
        dishes=dishes,
        selected_dish=selected_dish,
        subcats=subcats,
        selected_subcat=selected_subcat,
        methods=methods,
        selected_method=selected_method,
        variations=variations,
        selected_var=selected_var,
        result=result
    )



@app.route('/ao_star_user', methods=['GET', 'POST'])
def ao_star_user():
    if request.method == 'POST':
        spice = request.form.get('spice')
        time = request.form.get('time')
        diet = request.form.get('diet')

        query_str = f"select_recipe_cost([{spice},{time},{diet}], Cost)."
        results = list(prolog.query(query_str))

        if results:
            cost = results[0]['Cost']
            message = f"Recommended Recipe Cost for your criteria: {cost}"
        else:
            message = 'No matching recipe found.'

        # Detect AJAX request and return JSON instead of rendering template
        if request.headers.get('X-Requested-With') == 'XMLHttpRequest':
            return jsonify({'message': message})

        # Fallback for normal form submit (optional)
        return render_template('ao_star_user.html', message=message)

    # For GET, render the form normally
    return render_template('ao_star_user.html')




                   

if __name__ == "__main__":
    app.run(debug=True)
