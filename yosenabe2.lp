% A number can be moved to any cell of an area that lies
% on the same column (same X) or the same row (same Y),
% other than the number's own cell.
possible(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.
possible(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% Each number is moved to exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :- number(X,Y,_).

% An area is occupied if some number is moved into one of its cells.
occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).

% Every area must be occupied.
:- area(_,_,A), not occupied(A).

#show target/4.