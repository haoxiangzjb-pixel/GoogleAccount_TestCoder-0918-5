% Prolog rules for grandparent-grandchild relationships

% Define parent-child relationships (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent relationship
% A person X is a grandparent of person Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandfather relationship (optional, if you want to distinguish)
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Define grandmother relationship (optional, if you want to distinguish)
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Example gender facts (optional)
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).