% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系规则（如果需要区分性别）
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), X = tom.

% 定义祖母关系规则（如果需要区分性别）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), X = ann.

% 定义祖先关系（更通用的规则，可以是任意代数的祖先）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).