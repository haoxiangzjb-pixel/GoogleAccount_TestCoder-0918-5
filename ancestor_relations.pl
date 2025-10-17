% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, pat).
parent(pat, jim).

% 祖父关系规则：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系规则：如果X是Y的母亲，Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 性别定义
male(tom).
male(bob).
male(jim).
male(pat).

female(pam).
female(liz).

% 祖孙关系规则（不区分性别）：如果X是Y的父辈，Y是Z的父辈，则X是Z的祖辈
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 曾祖父关系规则
greatgrandfather(X, Z) :-
    parent(X, Y),
    parent(Y, A),
    parent(A, Z),
    male(X).

% 曾祖母关系规则
greatgrandmother(X, Z) :-
    parent(X, Y),
    parent(Y, A),
    parent(A, Z),
    female(X).

% 曾祖父母关系规则（不区分性别）
greatgrandparent(X, Z) :-
    parent(X, Y),
    parent(Y, A),
    parent(A, Z).