% 定义父子关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，且Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，且Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Z的祖先，如果X是Z的直接父母或X是Z父母的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义男性和女性的示例事实
male(tom).
male(bob).
male(jim).
male(pat).

female(liz).
female(ann).

% 祖孙关系：X是Z的祖父母（祖父或祖母）
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 曾祖父关系
greatgrandfather(X, Z) :- parent(X, Y), grandparent(Y, Z), male(X).

% 曾祖母关系
greatgrandmother(X, Z) :- parent(X, Y), grandparent(Y, Z), female(X).

% 曾祖父母关系
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).