% 定义父母关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系规则（更通用）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).