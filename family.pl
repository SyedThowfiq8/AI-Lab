% --- Facts ---
parent(alice, david).
parent(marry, david).
parent(tom, alice).
parent(tim, marry).
parent(alice, harry).
parent(tom, maxwell).
parent(maxwell, miller).

% --- Rules ---
grandparent(X, Y) :- 
    parent(X, Z), 
    parent(Z, Y).
sibling(X, Y) :- 
    parent(Z, X), 
    parent(Z, Y), 
    X \= Y.
cousin(X, Y) :- 
    parent(P1, X), 
    parent(P2, Y), 
    sibling(P1, P2), 
    X \= Y.
