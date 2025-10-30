% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, bob).

% 定义祖孙关系规则
% X 是 Z 的祖父/祖母，如果 X 是 Y 的父母，且 Y 是 Z 的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系规则（可选，与grandparent是反向关系）
grandchild(Z, X) :- grandparent(X, Z).

% 定义曾祖孙关系规则（额外扩展，如果需要的话）
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).