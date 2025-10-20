% 定义基本的父子关系事实
parent(tom, bob).
parent(tom, lisa).
parent(bob, ann).
parent(bob, chris).
parent(lisa, diana).
parent(lisa, eve).
parent(ann, frank).
parent(chris, grace).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系（祖父或祖母）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别
male(tom).
male(bob).
male(chris).
male(frank).

female(lisa).
female(ann).
female(diana).
female(eve).
female(grace).