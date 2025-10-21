% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖先关系规则
ancestor(X, Y) :- parent(X, Y).  % X是Y的直接父亲，则X是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).  % X是Z的父亲，且Z是Y的祖先，则X是Y的祖先

% 定义祖孙关系规则（祖孙关系是祖先关系的一个特例，但跳过一代）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).  % X是Y的父亲，Y是Z的父亲，则X是Z的祖父/祖母

% 更通用的祖孙关系（祖先关系，但至少隔两代）
descendant(X, Y) :- parent(Y, X).  % X是Y的直接孩子
descendant(X, Y) :- parent(Z, X), descendant(Z, Y).  % X是Z的孩子，且Z是Y的后代，则X是Y的后代

% 测试查询示例：
% ?- grandparent(tom, liz).  % 应该返回true
% ?- grandparent(tom, jim).  % 应该返回true
% ?- ancestor(tom, jim).     % 应该返回true
% ?- ancestor(liz, tom).     % 应该返回false