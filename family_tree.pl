% База фактов о семье (Family facts database in Prolog)

% Предикаты для родительских отношений
% parent(X, Y) означает, что X - родитель Y
parent(anna, svetlana).
parent(anna, dmitry).
parent(boris, svetlana).
parent(boris, dmitry).
parent(svetlana, maria).
parent(svetlana, alexei).
parent(dmitry, ekaterina).
parent(olga, maria).
parent(olga, alexei).
parent(ivan, ekaterina).

% Предикаты для брачных отношений
% married(X, Y) означает, что X и Y женаты
married(anna, boris).
married(boris, anna).
married(svetlana, olga).
married(olga, svetlana).
married(dmitry, ivan).
married(ivan, dmitry).

% Пол
% female(X) означает, что X - женщина
female(anna).
female(svetlana).
female(maria).
female(ekaterina).
female(olga).

% male(X) означает, что X - мужчина
male(boris).
male(dmitry).
male(alexei).
male(ivan).

% Правила
% mother(X, Y) - X мать Y
mother(X, Y) :- parent(X, Y), female(X).

% father(X, Y) - X отец Y
father(X, Y) :- parent(X, Y), male(X).

% child(X, Y) - X ребенок Y
child(X, Y) :- parent(Y, X).

% son(X, Y) - X сын Y
son(X, Y) :- child(X, Y), male(X).

% daughter(X, Y) - X дочь Y
daughter(X, Y) :- child(X, Y), female(X).

% sibling(X, Y) - X и Y братья или сестры
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% brother(X, Y) - X брат Y
brother(X, Y) :- sibling(X, Y), male(X).

% sister(X, Y) - X сестра Y
sister(X, Y) :- sibling(X, Y), female(X).

% grandfather(X, Y) - X дедушка Y
grandfather(X, Y) :- parent(X, Z), parent(Z, Y), male(X).

% grandmother(X, Y) - X бабушка Y
grandmother(X, Y) :- parent(X, Z), parent(Z, Y), female(X).

% grandson(X, Y) - X внук Y
grandson(X, Y) :- child(X, Z), parent(Y, Z), male(X).

% granddaughter(X, Y) - X внучка Y
granddaughter(X, Y) :- child(X, Z), parent(Y, Z), female(X).