% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(иван).
male(пётр).
male(андрей).
male(олег).
male(виталий).
male(сергей).

% Женщины (Females)
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(наташа).
female(дарья).

% Родители (Parents)
% Format: parent(родитель, ребёнок) (Format: parent(parent, child))
parent(иван, пётр).
parent(иван, анна).
parent(мария, пётр).
parent(мария, анна).
parent(пётр, ольга).
parent(пётр, сергей).
parent(ольга, ольга).
parent(ольга, сергей).
parent(андрей, наташа).
parent(екатерина, наташа).
parent(олег, виталий).
parent(дарья, виталий).

% Супруги (Spouses)
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, ольга).
spouse(ольга, пётр).
spouse(андрей, екатерина).
spouse(екатерина, андрей).
spouse(олег, дарья).
spouse(дарья, олег).

% Правила (Rules)
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).