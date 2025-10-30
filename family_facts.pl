% База фактов о семье на языке Prolog

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(виталий).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).

% Родительские отношения
parent(иван, пётр).     % Иван - родитель Петра
parent(иван, ольга).    % Иван - родитель Ольги
parent(мария, пётр).    % Мария - родитель Петра
parent(мария, ольга).   % Мария - родитель Ольги

parent(пётр, анна).     % Пётр - родитель Анны
parent(пётр, сергей).   % Пётр - родитель Сергея
parent(ольга, анна).    % Ольга - родитель Анны
parent(ольга, сергей).  % Ольга - родитель Сергея

parent(сергей, виталий). % Сергей - родитель Виталия
parent(екатерина, виталий). % Екатерина - родитель Виталия

parent(андрей, татьяна). % Андрей - родитель Татьяны
parent(анна, татьяна).   % Анна - родитель Татьяны

% Предикат для определения отца
father(Father, Child) :-
    parent(Father, Child),
    male(Father).

% Предикат для определения матери
mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

% Предикат для определения ребёнка
child(Child, Parent) :-
    parent(Parent, Child).

% Предикат для определения брата
brother(Brother, Person) :-
    male(Brother),
    parent(Parent, Brother),
    parent(Parent, Person),
    Brother \= Person.

% Предикат для определения сестры
sister(Sister, Person) :-
    female(Sister),
    parent(Parent, Sister),
    parent(Parent, Person),
    Sister \= Person.

% Предикат для определения дедушки
grandfather(Grandfather, Grandchild) :-
    parent(Grandfather, Parent),
    parent(Parent, Grandchild),
    male(Grandfather).

% Предикат для определения бабушки
grandmother(Grandmother, Grandchild) :-
    parent(Grandmother, Parent),
    parent(Parent, Grandchild),
    female(Grandmother).

% Предикат для определения бабушки/дедушки
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% Предикат для определения дяди
uncle(Uncle, Person) :-
    parent(Parent, Person),
    brother(Uncle, Parent).

% Предикат для определения тёти
aunt(Aunt, Person) :-
    parent(Parent, Person),
    sister(Aunt, Parent).