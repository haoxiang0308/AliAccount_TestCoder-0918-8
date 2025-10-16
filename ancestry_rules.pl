% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系的规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖父关系的规则（如果需要区分性别）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系的规则（如果需要区分性别）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 性别定义（可选）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).