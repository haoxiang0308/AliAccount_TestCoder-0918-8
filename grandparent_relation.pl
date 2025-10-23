% 定义父母关系
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, david).
parent(tom, sarah).
parent(lisa, ann).
parent(david, bob).

% 定义祖父母关系规则
% X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系（更通用的规则，可以处理祖父母、曾祖父母等）
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).