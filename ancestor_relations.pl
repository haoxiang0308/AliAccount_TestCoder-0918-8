% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(liz, ann).
parent(liz, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分的话）
% 在这个例子中，我们使用相同的规则，但可以添加性别信息来区分
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 性别信息（可选，用于区分祖父和祖母）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).