% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mike, tom).

% 定义祖先关系规则
ancestor(X, Y) :- parent(X, Y).  % X是Y的直接父亲，则X是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).  % 如果X是Z的父亲，且Z是Y的祖先，则X是Y的祖先

% 定义祖孙关系规则（特指祖父-孙或祖母-孙关系）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).  % X是Z的祖父或祖母

% 定义更远的祖孙关系（如曾祖父-曾孙等）
great_grandparent(X, Z) :- grandparent(X, Y), parent(Y, Z).  % X是Z的曾祖父或曾祖母

% 查询示例:
% ?- grandparent(tom, liz).  % 询问tom是否是liz的祖父
% ?- ancestor(mike, liz).   % 询问mike是否是liz的祖先