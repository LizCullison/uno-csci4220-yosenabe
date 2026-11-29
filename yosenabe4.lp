% A number can be moved to any cell of an area that lies
% on the same column (same X) or the same row (same Y),
% other than the number's own cell.
possible(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.
possible(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% Each number is moved to exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :- number(X,Y,_).

% An area is occupied if some number is moved into one of its cells.
occupied(A) :- target(_,_,XX,YY), area(XX,YY,A).
:- area(_,_,A), not occupied(A).

% passes(X,Y,CX,CY): the path of the number starting at (X,Y)
% covers cell (CX,CY), including its start and end cells.

% Movement along the second coordinate (same X)
passes(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), Y <= C, C <= YY.
passes(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), YY <= C, C <= Y.

% Movement along the first coordinate (same Y)
passes(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), X <= C, C <= XX.
passes(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), XX <= C, C <= X.

% Paths of two different numbers must not share any cell.
:- passes(X1,Y1,CX,CY), passes(X2,Y2,CX,CY), (X1,Y1) < (X2,Y2).

% If an area has a goal, the numbers moved into it must sum to the goal.
:- goal(A,G),
    G != #sum { N,X,Y : target(X,Y,XX,YY), area(XX,YY,A), number(X,Y,N) }.

#show target/4.