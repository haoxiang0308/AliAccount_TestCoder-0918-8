% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
% 如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义孙子/孙女关系规则（祖父母关系的反向）
grandchild(Z, X) :- 
    grandparent(X, Z).

% 定义祖父关系（如果祖父母是男性）
father_grandparent(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系（如果祖父母是女性）
mother_grandparent(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 查询示例：
% ?- grandparent(tom, ann).  % 询问tom是否是ann的祖父母
% ?- grandparent(X, jim).    % 询问谁是jim的祖父母
% ?- grandchild(jim, tom).   % 询问jim是否是tom的孙子