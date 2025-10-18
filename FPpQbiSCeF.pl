% 定义父子关系（示例事实）
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 祖父/祖母关系：如果X是Y的parent，且Y是Z的parent，则X是Z的grandparent
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 孙子/孙女关系：如果X是Y的grandparent，则Y是X的grandchild
grandchild(Y, X) :- grandparent(X, Y).

% 祖父关系（仅限男性）：如果X是男性且是Z的grandparent
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 祖母关系（仅限女性）：如果X是女性且是Z的grandparent
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 性别定义（示例）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).