% ==========================
% FACTS (dynamic knowledge base)
% ==========================
:- multifile recipe/5.
:- dynamic recipe/5.   % allow add/remove at runtime

:- discontiguous variation/6.
:- discontiguous variation_rating/2.
:- discontiguous pan_type/3.
:- discontiguous cooking_method/3.
:- discontiguous baking_method/3.
:- discontiguous rolling_method/3.
:- discontiguous broth_type/3.
:- discontiguous sauce_type/3.
:- discontiguous filling_type/3.
:- discontiguous addition/3.
:- discontiguous type/3.


% Initial dataset
recipe(dosa, indian, medium, [rice, lentil, salt, water], [vegan, vegetarian, gluten_free]).
recipe(chicken_biryani, indian, hard, [chicken, rice, spices, onion], [non_veg]).
recipe(palak_paneer, indian, medium, [spinach, paneer, spices], [vegetarian]).

recipe(pizza, italian, medium, [flour, cheese, tomato, olive], [vegetarian]).
recipe(pasta, italian, easy, [flour, egg, sauce], [non_veg]).
recipe(risotto, italian, medium, [rice, mushroom, cheese], [vegetarian, gluten_free]).

recipe(sushi, japanese, hard, [rice, fish, seaweed], [non_veg, gluten_free]).
recipe(ramen, japanese, medium, [noodles, pork, broth], [non_veg]).
recipe(tempura, japanese, medium, [shrimp, flour, oil], [non_veg]).

recipe(falafel, middle_eastern, medium, [chickpeas, onion, garlic], [vegan, gluten_free]).
recipe(hummus, middle_eastern, easy, [chickpeas, sesame, olive_oil], [vegan, gluten_free]).
recipe(shawarma, middle_eastern, medium, [chicken, spices, bread], [non_veg]).

recipe(tacos, mexican, easy, [tortilla, beef, lettuce], [non_veg]).
recipe(guacamole, mexican, easy, [avocado, tomato, onion], [vegan, gluten_free]).
recipe(burrito, mexican, medium, [beans, rice, tortilla], [vegetarian]).

recipe(fried_rice, chinese, easy, [rice, egg, soy_sauce], [non_veg]).
recipe(dumplings, chinese, medium, [flour, pork, cabbage], [non_veg]).
recipe(mapo_tofu, chinese, medium, [tofu, chili, sauce], [vegetarian, gluten_free]).

% ========== Pizza ==========
recipe(pizza, italian, medium, [flour, cheese, tomato, olive], [vegetarian]).
variation(pizza, margherita_pizza, italian, medium, [flour, cheese, tomato, basil], [vegetarian]).
variation(pizza, paneer_pizza, italian, medium, [flour, cheese, tomato, paneer, olive], [vegetarian]).
variation(pizza, mexican_pizza, italian, medium, [flour, cheese, tomato, jalapeno, olive], [vegetarian]).
variation(pizza, bbq_chicken_pizza, italian, medium, [flour, chicken, bbq_sauce, cheese], [non_veg]).
baking_method(pizza, oven, margherita_pizza).
baking_method(pizza, oven, paneer_pizza).
baking_method(pizza, grill, mexican_pizza).
baking_method(pizza, oven, bbq_chicken_pizza).
variation_rating(margherita_pizza, 4).
variation_rating(paneer_pizza, 4).
variation_rating(mexican_pizza, 3).
variation_rating(bbq_chicken_pizza, 3).

% ========== Dosa ==========
recipe(dosa, indian, medium, [rice, lentil, salt, water], [vegan, vegetarian, gluten_free]).
variation(dosa, masala_dosa, indian, medium, [rice, lentil, potato, spices, onion], [vegan, vegetarian, gluten_free]).
variation(dosa, onion_dosa, indian, medium, [rice, lentil, onion, salt, water], [vegan, vegetarian, gluten_free]).
variation(dosa, ghee_roast, indian, medium, [rice, lentil, ghee], [vegetarian, gluten_free]).
variation(dosa, paper_dosa, indian, medium, [rice, lentil, salt, water], [vegan, vegetarian, gluten_free]).
variation(dosa, rava_dosa, indian, medium, [semolina, rice_flour, spices], [vegan, vegetarian, gluten_free]).
pan_type(dosa, classic_tawa, masala_dosa).
pan_type(dosa, classic_tawa, onion_dosa).
pan_type(dosa, ghee_tawa, ghee_roast).
pan_type(dosa, classic_tawa, paper_dosa).
pan_type(dosa, nonstick_tawa, rava_dosa).
variation_rating(masala_dosa, 5).
variation_rating(onion_dosa, 4).
variation_rating(ghee_roast, 4).
variation_rating(paper_dosa, 3).
variation_rating(rava_dosa, 4).

% ========== Chicken Biryani ==========
recipe(chicken_biryani, indian, hard, [chicken, rice, spices, onion], [non_veg]).
variation(chicken_biryani, hyderabadi_biryani, indian, hard, [chicken, rice, saffron, spices], [non_veg]).
variation(chicken_biryani, lucknowi_biryani, indian, hard, [chicken, rice, yogurt, spices], [non_veg]).
cooking_method(chicken_biryani, dum, hyderabadi_biryani).
cooking_method(chicken_biryani, pakki, lucknowi_biryani).
variation_rating(hyderabadi_biryani, 5).
variation_rating(lucknowi_biryani, 4).

% ========== Palak Paneer ==========
recipe(palak_paneer, indian, medium, [spinach, paneer, spices], [vegetarian]).
variation(palak_paneer, creamy_palak_paneer, indian, medium, [spinach, paneer, cream, spices], [vegetarian]).
variation(palak_paneer, tandoori_palak_paneer, indian, medium, [spinach, paneer, tandoori_spices], [vegetarian]).
addition(palak_paneer, cream, creamy_palak_paneer).
addition(palak_paneer, tandoori, tandoori_palak_paneer).
variation_rating(creamy_palak_paneer, 4).
variation_rating(tandoori_palak_paneer, 4).

% ========== Pasta ==========
recipe(pasta, italian, easy, [flour, egg, sauce], [non_veg]).
variation(pasta, alfredo_pasta, italian, easy, [flour, cream, cheese, garlic], [vegetarian]).
variation(pasta, spaghetti_bolognese, italian, medium, [flour, beef, tomato_sauce], [non_veg]).
sauce_type(pasta, cream, alfredo_pasta).
sauce_type(pasta, tomato, spaghetti_bolognese).
variation_rating(alfredo_pasta, 4).
variation_rating(spaghetti_bolognese, 4).

% ========== Sushi ==========
recipe(sushi, japanese, hard, [rice, fish, seaweed], [non_veg, gluten_free]).
variation(sushi, california_roll, japanese, hard, [rice, crab, avocado, cucumber], [non_veg, gluten_free]).
variation(sushi, spicy_tuna_roll, japanese, hard, [rice, tuna, chili_sauce], [non_veg, gluten_free]).
rolling_method(sushi, inside_out, california_roll).
rolling_method(sushi, classic, spicy_tuna_roll).
variation_rating(california_roll, 5).
variation_rating(spicy_tuna_roll, 4).

% ========== Ramen ==========
recipe(ramen, japanese, medium, [noodles, pork, broth], [non_veg]).
variation(ramen, tonkotsu_ramen, japanese, medium, [noodles, pork, broth, egg], [non_veg]).
variation(ramen, miso_ramen, japanese, medium, [noodles, miso, vegetables], [vegetarian]).
broth_type(ramen, pork_broth, tonkotsu_ramen).
broth_type(ramen, miso_broth, miso_ramen).
variation_rating(tonkotsu_ramen, 5).
variation_rating(miso_ramen, 4).

% ========== Falafel ==========
recipe(falafel, middle_eastern, medium, [chickpeas, onion, garlic], [vegan, gluten_free]).
variation(falafel, spicy_falafel, middle_eastern, medium, [chickpeas, spices, chili], [vegan, gluten_free]).
variation(falafel, classic_falafel, middle_eastern, medium, [chickpeas, garlic, onion], [vegan, gluten_free]).
cooking_method(falafel, deep_fried, spicy_falafel).
cooking_method(falafel, baked, classic_falafel).
variation_rating(spicy_falafel, 5).
variation_rating(classic_falafel, 4).

% ========== Hummus ==========
recipe(hummus, middle_eastern, easy, [chickpeas, sesame, olive_oil], [vegan, gluten_free]).
variation(hummus, roasted_garlic_hummus, middle_eastern, easy, [chickpeas, sesame, garlic], [vegan, gluten_free]).
variation(hummus, spicy_hummus, middle_eastern, easy, [chickpeas, sesame, chili], [vegan, gluten_free]).
addition(hummus, roasted_garlic, roasted_garlic_hummus).
addition(hummus, chili, spicy_hummus).
variation_rating(roasted_garlic_hummus, 5).
variation_rating(spicy_hummus, 5).

% ========== Tacos ==========
recipe(tacos, mexican, easy, [tortilla, beef, lettuce], [non_veg]).
variation(tacos, fish_tacos, mexican, easy, [tortilla, fish, salsa], [non_veg]).
variation(tacos, beef_tacos, mexican, easy, [tortilla, beef, lettuce], [non_veg]).
filling_type(tacos, fish, fish_tacos).
filling_type(tacos, beef, beef_tacos).
variation_rating(fish_tacos, 4).
variation_rating(beef_tacos, 4).

% ========== Guacamole ==========
recipe(guacamole, mexican, easy, [avocado, tomato, onion], [vegan, gluten_free]).
variation(guacamole, classic_guacamole, mexican, easy, [avocado, tomato, onion, lime], [vegan, gluten_free]).
variation(guacamole, spicy_guacamole, mexican, easy, [avocado, tomato, onion, chili], [vegan, gluten_free]).
addition(guacamole, lime, classic_guacamole).
addition(guacamole, chili, spicy_guacamole).
variation_rating(classic_guacamole, 5).
variation_rating(spicy_guacamole, 5).

% ========== Fried Rice ==========
recipe(fried_rice, chinese, easy, [rice, egg, soy_sauce], [non_veg]).
variation(fried_rice, egg_fried_rice, chinese, easy, [rice, egg, soy_sauce], [non_veg]).
variation(fried_rice, vegetable_fried_rice, chinese, easy, [rice, vegetables, soy_sauce], [vegan]).
type(fried_rice, egg, egg_fried_rice).
type(fried_rice, vegetable, vegetable_fried_rice).
variation_rating(egg_fried_rice, 4).
variation_rating(vegetable_fried_rice, 4).

% ========== Dumplings ==========
recipe(dumplings, chinese, medium, [flour, pork, cabbage], [non_veg]).
variation(dumplings, pork_dumplings, chinese, medium, [flour, pork, cabbage], [non_veg]).
variation(dumplings, vegetable_dumplings, chinese, medium, [flour, vegetables], [vegan]).
filling_type(dumplings, pork, pork_dumplings).
filling_type(dumplings, vegetable, vegetable_dumplings).
variation_rating(pork_dumplings, 4).
variation_rating(vegetable_dumplings, 4).

% ========== Mapo Tofu ==========
recipe(mapo_tofu, chinese, medium, [tofu, chili, sauce], [vegetarian, gluten_free]).
variation(mapo_tofu, traditional_mapo_tofu, chinese, medium, [tofu, chili, pork], [non_veg, gluten_free]).
variation(mapo_tofu, vegetarian_mapo_tofu, chinese, medium, [tofu, chili, mushrooms], [vegetarian, gluten_free]).
type(mapo_tofu, traditional, traditional_mapo_tofu).
type(mapo_tofu, vegetarian, vegetarian_mapo_tofu).
variation_rating(traditional_mapo_tofu, 4).
variation_rating(vegetarian_mapo_tofu, 4).



% ==========================
% RULES / QUERIES
% ==========================

recommend_recursive(Cuisine, Diet, Recipe) :-
    recipe(Recipe, Cuisine, _, _, DietList),
    ( var(Diet) ; member(Diet, DietList) ).

% Collect all
recommend_all(Cuisine, Diet, Recipes) :-
    findall(R, recommend_recursive(Cuisine, Diet, R), All),
    list_to_set(All, Recipes).

recommend_first(Cuisine, Diet, Recipe) :-
    recipe(Recipe, Cuisine, _, _, DietList),
    (var(Diet) ; member(Diet, DietList)),
    !.

% Combine ingredients
combine_ingredients(Recipe1, Recipe2, Combined) :-
    recipe(Recipe1, _, _, Ingredients1, _),
    recipe(Recipe2, _, _, Ingredients2, _),
    append(Ingredients1, Ingredients2, Combined).

recommend_by_ingredient(Cuisine, Ingredient, Recipe) :-
    recipe(Recipe, Cuisine, _, Ingredients, _),
    member(Ingredient, Ingredients),
    !.

recommend_by_difficulty(Cuisine, Difficulty, Recipe) :-
    recipe(Recipe, Cuisine, Difficulty, _, _).

vegan_recipes(Cuisine, Recipe) :-
    recipe(Recipe, Cuisine, _, _, DietList),
    member(vegan, DietList).

gluten_free_recipes(Cuisine, Recipe) :-
    recipe(Recipe, Cuisine, _, _, DietList),
    member(gluten_free, DietList).

all_recipes(Cuisine, Recipe) :-
    recipe(Recipe, Cuisine, _, _, _).

recipe_diets(Recipe, Diet) :-
    recipe(Recipe, _, _, _, DietList),
    member(Diet, DietList).
% ==========================
% RULE: Recipes WITHOUT a specific ingredient
% ==========================
recipes_without_ingredient(Cuisine, ExcludeIngredient, Recipe, IngredientsWithout) :-
    recipe(Recipe, Cuisine, _, Ingredients, _),
    \+ member(ExcludeIngredient, Ingredients),       % Negation: exclude recipes containing this ingredient
    IngredientsWithout = Ingredients.               % Return the remaining ingredients

% ==========================
% RULE: Count total recipes
% ==========================
count_recipes(Count) :-
    findall(R, recipe(R, _, _, _, _), Recipes),
    length(Recipes, Count).

    
% ==========================
% Cooking steps for all dishes
% ==========================

% Dosa
cooking_step(dosa, 1, 'Soak rice and lentils for 4-6 hours.').
cooking_step(dosa, 2, 'Grind soaked rice and lentils into a smooth batter.').
cooking_step(dosa, 3, 'Ferment the batter overnight.').
cooking_step(dosa, 4, 'Heat a griddle, pour batter, and spread thin.').
cooking_step(dosa, 5, 'Cook until crisp and golden. Serve with chutney.').

% Chicken Biryani
cooking_step(chicken_biryani, 1, 'Marinate chicken with spices and yogurt.').
cooking_step(chicken_biryani, 2, 'Cook rice until 70% done separately.').
cooking_step(chicken_biryani, 3, 'Layer chicken and rice, cook on low heat for 30 minutes.').
cooking_step(chicken_biryani, 4, 'Garnish with fried onions and serve hot.').

% Palak Paneer
cooking_step(palak_paneer, 1, 'Blanch and puree spinach.').
cooking_step(palak_paneer, 2, 'Saute onions, garlic, and spices.').
cooking_step(palak_paneer, 3, 'Add spinach puree and cook.').
cooking_step(palak_paneer, 4, 'Add paneer cubes, simmer gently.').
cooking_step(palak_paneer, 5, 'Serve with roti or rice.').

% Pizza
cooking_step(pizza, 1, 'Prepare the dough and let it rise.').
cooking_step(pizza, 2, 'Roll out dough and add tomato sauce.').
cooking_step(pizza, 3, 'Spread cheese and toppings.').
cooking_step(pizza, 4, 'Bake in hot oven until crust is golden.').
cooking_step(pizza, 5, 'Slice and serve.').

% Pasta
cooking_step(pasta, 1, 'Prepare pasta dough and roll it out.').
cooking_step(pasta, 2, 'Cut pasta and boil till al dente.').
cooking_step(pasta, 3, 'Prepare sauce to your choice.').
cooking_step(pasta, 4, 'Mix pasta with sauce and serve hot.').

% Risotto
cooking_step(risotto, 1, 'Heat broth in a separate pot.').
cooking_step(risotto, 2, 'Saute onion and mushroom.').
cooking_step(risotto, 3, 'Add rice and gradually add broth, stirring constantly.').
cooking_step(risotto, 4, 'Finish with cheese and serve.').

% Sushi
cooking_step(sushi, 1, 'Cook sushi rice and season with vinegar.').
cooking_step(sushi, 2, 'Prepare fresh fish and seaweed sheets.').
cooking_step(sushi, 3, 'Place rice and fish on seaweed and roll tightly.').
cooking_step(sushi, 4, 'Slice rolls and serve with soy sauce.').

% Ramen
cooking_step(ramen, 1, 'Prepare broth and set aside.').
cooking_step(ramen, 2, 'Cook noodles until tender.').
cooking_step(ramen, 3, 'Cook pork and slice.').
cooking_step(ramen, 4, 'Serve noodles in broth topped with pork.').

% Tempura
cooking_step(tempura, 1, 'Prepare tempura batter.').
cooking_step(tempura, 2, 'Dip shrimp in batter.').
cooking_step(tempura, 3, 'Deep fry until golden and crisp.').
cooking_step(tempura, 4, 'Drain and serve.').

% Falafel
cooking_step(falafel, 1, 'Soak chickpeas overnight.').
cooking_step(falafel, 2, 'Grind chickpeas with onion and garlic.').
cooking_step(falafel, 3, 'Form balls and deep fry until golden.').
cooking_step(falafel, 4, 'Serve with tahini or salad.').

% Hummus
cooking_step(hummus, 1, 'Soak chickpeas overnight.').
cooking_step(hummus, 2, 'Cook chickpeas until soft.').
cooking_step(hummus, 3, 'Blend chickpeas with sesame and olive oil.').
cooking_step(hummus, 4, 'Serve with bread or veggies.').

% Shawarma
cooking_step(shawarma, 1, 'Marinate chicken with spices.').
cooking_step(shawarma, 2, 'Grill or roast chicken.').
cooking_step(shawarma, 3, 'Slice chicken and wrap with bread and veggies.').
cooking_step(shawarma, 4, 'Serve hot.').

% Tacos
cooking_step(tacos, 1, 'Cook beef with spices.').
cooking_step(tacos, 2, 'Warm tortillas.').
cooking_step(tacos, 3, 'Assemble beef and lettuce in tortillas.').
cooking_step(tacos, 4, 'Serve with salsa.').

% Guacamole
cooking_step(guacamole, 1, 'Mash avocados.').
cooking_step(guacamole, 2, 'Add chopped tomato and onion.').
cooking_step(guacamole, 3, 'Season with salt and lime.').
cooking_step(guacamole, 4, 'Serve with chips.').

% Burrito
cooking_step(burrito, 1, 'Cook beans and rice.').
cooking_step(burrito, 2, 'Warm tortillas.').
cooking_step(burrito, 3, 'Assemble beans, rice, and fillings in tortilla.').
cooking_step(burrito, 4, 'Roll and serve.').

% Fried Rice
cooking_step(fried_rice, 1, 'Cook rice and let cool.').
cooking_step(fried_rice, 2, 'Scramble eggs and set aside.').
cooking_step(fried_rice, 3, 'Stir fry rice, eggs, and soy sauce.').
cooking_step(fried_rice, 4, 'Serve hot.').

% Dumplings
cooking_step(dumplings, 1, 'Prepare flour dough.').
cooking_step(dumplings, 2, 'Fill with ground pork and cabbage.').
cooking_step(dumplings, 3, 'Wrap and seal dumplings.').
cooking_step(dumplings, 4, 'Boil or steam until cooked.').
cooking_step(dumplings, 5, 'Serve with dipping sauce.').

% Mapo Tofu
cooking_step(mapo_tofu, 1, 'Cook chili sauce and spices.').
cooking_step(mapo_tofu, 2, 'Add tofu cubes gently to sauce.').
cooking_step(mapo_tofu, 3, 'Simmer and thicken sauce.').
cooking_step(mapo_tofu, 4, 'Serve hot with rice.').

% ==========================
% Recipe steps predicates
% ==========================

recipe_steps(Recipe, Steps) :-
    recipe_steps_helper(Recipe, 1, Steps).

% Base case: no step found for the current number
recipe_steps_helper(Recipe, StepNum, []) :-
    \+ cooking_step(Recipe, StepNum, _).

% Recursive case: fetch current step description and recurse for next step
recipe_steps_helper(Recipe, StepNum, [Desc|RestSteps]) :-
    cooking_step(Recipe, StepNum, Desc),
    NextStepNum is StepNum + 1,
    recipe_steps_helper(Recipe, NextStepNum, RestSteps).




    % Sample nutrition facts for your ingredients (expand as needed)
nutrition(rice, 130, 2.7, 0.3).
nutrition(lentil, 116, 9.0, 0.3).
nutrition(salt, 0, 0, 0).
nutrition(water, 0, 0, 0).
nutrition(chicken, 239, 27, 14).
nutrition(spices, 10, 0.5, 0).
nutrition(onion, 40, 1.1, 0).
nutrition(spinach, 23, 2.9, 0.4).
nutrition(paneer, 265, 18, 20).
nutrition(flour, 364, 10, 1).
nutrition(cheese, 402, 25, 33).
nutrition(tomato, 18, 0.9, 0.2).
nutrition(olive, 115, 0.8, 10.7).
nutrition(egg, 78, 6.3, 5.3).
nutrition(sauce, 50, 1.0, 2.0).
nutrition(mushroom, 22, 3.1, 0.3).
nutrition(fish, 206, 22, 12).
nutrition(seaweed, 45, 5, 0.3).
nutrition(noodles, 138, 5, 2.0).
nutrition(pork, 242, 27, 14).
nutrition(broth, 10, 1, 0).
nutrition(shrimp, 85, 18, 1).
nutrition(oil, 119, 0, 13.6).
nutrition(chickpeas, 164, 9, 2.6).
nutrition(garlic, 4, 0.2, 0).
nutrition(sesame, 52, 1.6, 4.5).
nutrition(olive_oil, 119, 0, 13.5).
nutrition(bread, 265, 9, 3.2).
nutrition(tortilla, 104, 3, 1.5).
nutrition(beef, 250, 26, 15).
nutrition(lettuce, 5, 0.5, 0).
nutrition(avocado, 160, 2, 15).
nutrition(beans, 127, 9, 0.5).
nutrition(soy_sauce, 10, 1, 0).
nutrition(cabbage, 25, 1, 0).
nutrition(tofu, 76, 8, 4.8).
nutrition(chili, 40, 2, 0.4).
nutrition(tomato_sauce, 30, 1, 0.5).

% Recursive nutrition summation
total_nutrition([], 0, 0, 0).
total_nutrition([I|T], Calories, Protein, Fat) :-
    nutrition(I, Cal, Prot, F), !,
    total_nutrition(T, CalRest, ProtRest, FatRest),
    Calories is Cal + CalRest,
    Protein is Prot + ProtRest,
    Fat is F + FatRest.
total_nutrition([_|T], Calories, Protein, Fat) :-
    total_nutrition(T, Calories, Protein, Fat).

% Call function: total nutrition for any Recipe
recipe_nutrition(Recipe, Calories, Protein, Fat) :-
    recipe(Recipe, _, _, Ingredients, _),
    total_nutrition(Ingredients, Calories, Protein, Fat).


% ==========================
% RATINGS (1–5 stars)
% ==========================
rating(dosa, 5).
rating(chicken_biryani, 5).
rating(palak_paneer, 4).
rating(pizza, 5).
rating(pasta, 4).
rating(risotto, 4).
rating(sushi, 5).
rating(ramen, 4).
rating(tempura, 4).
rating(falafel, 4).
rating(hummus, 5).
rating(shawarma, 4).
rating(tacos, 4).
rating(guacamole, 5).
rating(burrito, 4).
rating(fried_rice, 4).
rating(dumplings, 4).
rating(mapo_tofu, 4).

% ==========================
% A* SEARCH (by rating)
% ==========================
% Calculate cost from rating
rating_cost(Rating, Cost) :-
    Cost is 6 - Rating.

% Heuristic for both recipe and variation
heuristic(Recipe, H) :-
    (   rating(Recipe, R)
    ->  rating_cost(R, H)
    ;   variation_rating(Recipe, Rv), % variation_rating facts needed
        rating_cost(Rv, H)
    ).

% A* search expanded to consider both recipe and variations
a_star_all(Recipe, Rating, G, H, F) :-
    (   recipe(Recipe, _, _, _, _)
    ->  rating(Recipe, Rating)
    ;   variation(_, Recipe, _, _, _, _),
        variation_rating(Recipe, Rating)
    ),
    heuristic(Recipe, H),
    G is 0,
    F is G + H.



% Spice level costs
cost(spice_mild, 1).
cost(spice_medium, 2).
cost(spice_hot, 3).

% Cooking time costs
cost(time_short, 1).
cost(time_medium, 3).
cost(time_long, 5).

% Dietary tag costs
cost(diet_vegan, 2).
cost(diet_vegetarian, 1).
cost(diet_glutenfree, 1).
cost(diet_nonveg, 3).

% AO* cost calculation for multi-criteria recipe selection
select_recipe_cost(CriteriaList, TotalCost) :-
    maplist(cost_for_label, CriteriaList, Costs),
    sum_list(Costs, TotalCost).

cost_for_label(Label, Cost) :-
    cost(Label, Cost).



