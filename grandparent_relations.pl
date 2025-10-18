% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(pam, pat).
parent(pat, jim).
parent(jim, ann).
parent(ann, kate).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父母关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性
male(tom).
male(bob).
male(jim).

% 定义女性
female(pam).
female(pat).
female(liz).
female(ann).
female(kate).

% 定义兄弟姐妹关系辅助规则
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 定义叔叔/舅舅关系
uncle(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    male(X).

% 定义阿姨/姑姑关系
aunt(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    female(X).

% 定义孙子/孙女关系
grandchild(X, Z) :-
    grandparent(Z, X).

% 定义曾祖父母关系
greatgrandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).