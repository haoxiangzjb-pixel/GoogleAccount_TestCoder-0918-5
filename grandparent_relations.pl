% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mary, liz).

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

% 定义祖孙关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别事实
male(tom).
male(bob).
male(jim).
female(mary).
female(liz).
female(pat).
female(ann).

% 测试查询示例:
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, ann).  % 应该返回 true
% ?- grandfather(tom, liz).  % 应该返回 true
% ?- grandmother(mary, liz). % 应该返回 true