% Define parent relationships (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent rule
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Define grandchild rule (inverse of grandparent)
grandchild(Z, X) :- grandparent(X, Z).