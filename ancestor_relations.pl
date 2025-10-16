% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(sue, bob).
parent(joe, sam).
parent(sam, ana).
parent(ana, max).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).

% 定义祖先关系：X是Y的祖先，如果X直接是Y的父辈，或是Y父辈的祖先
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义孙子/孙女关系：X是Y的孙子/孙女，如果Y是X的祖父/祖母
grandchild(X, Y) :- ancestor(Y, X), X \= Y.

% 定义性别（示例）
male(tom).
male(bob).
male(joe).
male(sam).
male(max).

female(sue).
female(liz).
female(ana).