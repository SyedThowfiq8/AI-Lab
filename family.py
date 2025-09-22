from pyswip import Prolog
prolog = Prolog()
prolog.consult("family.pl")

def check_query(query):
    results = list(prolog.query(query))
    print(f"?- {query}.")
    if results:
        print("true .\n")
    else:
        print("false.\n")

check_query("parent(alice, david)")
check_query("parent(tom, alice)")
check_query("grandparent(tom, david)")
check_query("parent(tom, maxwell)")
check_query("sibling(alice, maxwell)")
check_query("parent(maxwell, miller)")
check_query("cousin(david, miller)")
