% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для пола
female(pam).
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% Правила для родства
mother(M, C) :- parent(M, C), female(M).
father(F, C) :- parent(F, C), male(F).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandmother(G, C) :- grandparent(G, C), female(G).
grandfather(G, C) :- grandparent(G, C), male(G).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правило для бабушки
grandma(X, Z) :- grandmother(X, Z).