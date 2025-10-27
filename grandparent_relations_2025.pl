% Prolog rules for grandparent-grandchild relationships

% Define parent-child relationships (facts)
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).
parent(mary, ann).
parent(mary, tom).

% Define grandparent rule
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% Define grandfather rule
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% Define grandmother rule
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% Define gender facts
male(tom).
male(bob).
male(jim).
male(pat).

female(ann).
female(liz).
female(mary).

% Additional rules for related family relationships
% Great-grandparent rule
great_grandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).

% Sibling rule
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Aunt/Uncle rule
aunt(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    female(X).

uncle(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    male(X).