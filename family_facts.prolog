% База фактов о семье (Family facts database in Prolog)

% Предикаты для обозначения родителей
% parent(X, Y) означает, что X - родитель Y
parent(anna, ivan).
parent(anna, maria).
parent(ivan, pavel).
parent(ivan, svetlana).
parent(maria, alexei).
parent(boris, ivan).
parent(boris, maria).
parent(daria, ivan).
parent(daria, maria).
parent(pavel, elena).
parent(pavel, andrei).
parent(svetlana, oleg).
parent(alexei, natalia).
parent(alexei, dmitri).

% Предикаты для обозначения пола
% male(X) означает, что X - мужчина
% female(X) означает, что X - женщина
male(boris).
male(ivan).
male(pavel).
male(alexei).
male(andrei).
male(oleg).
male(dmitri).

female(anna).
female(maria).
female(svetlana).
female(elena).
female(natalia).

% Предикаты для обозначения брака
married(anna, boris).
married(boris, anna).
married(ivan, daria).
married(daria, ivan).
married(pavel, elena).
married(elena, pavel).
married(maria, alexei).
married(alexei, maria).

% Правила для определения отношений

% father(X, Y) - X является отцом Y
father(X, Y) :- parent(X, Y), male(X).

% mother(X, Y) - X является матерью Y
mother(X, Y) :- parent(X, Y), female(X).

% child(X, Y) - X является ребенком Y
child(X, Y) :- parent(Y, X).

% son(X, Y) - X является сыном Y
son(X, Y) :- child(X, Y), male(X).

% daughter(X, Y) - X является дочерью Y
daughter(X, Y) :- child(X, Y), female(X).

% grandparent(X, Y) - X является бабушкой/дедушкой Y
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% grandfather(X, Y) - X является дедушкой Y
grandfather(X, Y) :- grandparent(X, Y), male(X).

% grandmother(X, Y) - X является бабушкой Y
grandmother(X, Y) :- grandparent(X, Y), female(X).

% sibling(X, Y) - X является братом или сестрой Y
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% brother(X, Y) - X является братом Y
brother(X, Y) :- sibling(X, Y), male(X).

% sister(X, Y) - X является сестрой Y
sister(X, Y) :- sibling(X, Y), female(X).

% uncle(X, Y) - X является дядей Y
uncle(X, Y) :- male(X), parent(Z, Y), sibling(X, Z).

% aunt(X, Y) - X является тетей Y
aunt(X, Y) :- female(X), parent(Z, Y), sibling(X, Z).