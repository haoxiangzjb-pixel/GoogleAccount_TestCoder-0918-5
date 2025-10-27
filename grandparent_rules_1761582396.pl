% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mary, bob).
parent(mary, ann).

% 定义祖父关系
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖父或祖母关系（即祖孙关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义男性
male(tom).
male(bob).
male(jim).
male(pat).

% 定义女性
female(mary).
female(liz).
female(ann).

% 定义孙子/孙女关系
grandchild(Z, X) :- grandparent(X, Z).

% 定义兄弟关系
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% 定义叔叔/伯伯关系
uncle(X, Z) :- parent(Y, Z), sibling(X, Y), male(X).

% 定义阿姨/姑姑关系
aunt(X, Z) :- parent(Y, Z), sibling(X, Y), female(X).