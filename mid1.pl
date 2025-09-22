% ----- Maze size -----
size(4,4).

% ----- Walls -----
wall(2,2).
wall(3,1).

% ----- Pits -----
pit(2,3).
pit(4,2).

% ----- Treasures -----
treasure(1,3).
treasure(3,4).

% ----- Legal Moves (up, down, left, right) -----
move((X,Y),(X1,Y)) :- X1 is X+1, X1 =< 4, \+ wall(X1,Y), \+ pit(X1,Y).   % right
move((X,Y),(X1,Y)) :- X1 is X-1, X1 > 0, \+ wall(X1,Y), \+ pit(X1,Y).    % left
move((X,Y),(X,Y1)) :- Y1 is Y+1, Y1 =< 4, \+ wall(X,Y1), \+ pit(X,Y1).   % down
move((X,Y),(X,Y1)) :- Y1 is Y-1, Y1 > 0, \+ wall(X,Y1), \+ pit(X,Y1).    % up

% ----- Path Search with Backtracking -----
path(Goal, Goal, Visited, Path) :-
    reverse([Goal|Visited], Path).

path(Current, Goal, Visited, Path) :-
    move(Current, Next),
    \+ member(Next, Visited),
    path(Next, Goal, [Current|Visited], Path).

% ----- Collect Treasures -----
collect([], []).
collect([(X,Y)|Rest], [treasure(X,Y)|T]) :-
    treasure(X,Y), !,
    collect(Rest, T).
collect([_|Rest], T) :- collect(Rest, T).
