% База фактов о семье на языке Prolog

% Мужчины
male(иван).
male(петр).
male(сергей).
male(андрей).
male(михаил).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(петр, андрей).
parent(петр, екатерина).
parent(ольга, андрей).
parent(ольга, екатерина).
parent(сергей, миша).
parent(сергей, дарья).
parent(анна, иван_мл).

% Браки
married(иван, мария).
married(петр, ольга).
married(сергей, екатерина).

% Правила
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).