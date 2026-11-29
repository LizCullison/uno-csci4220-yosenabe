% A number can be moved to any cell of an area that lies
% on the same column (same X) or the same row (same Y),
% other than the number's own cell.
possible(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.
possible(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% Each number is moved to exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.