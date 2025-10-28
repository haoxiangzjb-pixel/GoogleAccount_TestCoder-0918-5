% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的父亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖孙关系：X是Z的祖父母（祖父或祖母）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义男性和女性的基本事实
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).

% 定义孙子/孙女关系
grandchild(Z, X) :- grandparent(X, Z).

% 定义兄弟关系
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% 定义叔叔/伯父关系
uncle(X, Z) :- parent(Y, Z), sibling(X, Y), male(X).

% 定义姑姑/阿姨关系
aunt(X, Z) :- parent(Y, Z), sibling(X, Y), female(X).