% 定义祖孙关系的Prolog规则

% 定义父子关系的基本事实示例
parent(tom, bob).
parent(bob, liz).
parent(mary, bob).
parent(john, sam).
parent(sam, ann).

% 定义祖父关系规则：如果X是Y的父(母)，且Y是Z的父(母)，则X是Z的祖父(母)
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 为了更具体地定义祖父和祖母关系
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 性别定义示例
male(tom).
male(bob).
male(john).
male(sam).

female(mary).
female(liz).
female(ann).