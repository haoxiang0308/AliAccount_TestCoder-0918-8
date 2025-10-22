% База фактов о семье (Family facts database in Russian)

% Мужчины
male(иван).
male(павел).
male(андрей).
male(михаил).
male(алексей).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(дарья).

% Родительские отношения
parent(иван, андрей).
parent(иван, екатерина).
parent(мария, андрей).
parent(мария, екатерина).
parent(павел, алексей).
parent(ольга, алексей).
parent(андрей, миша).
parent(анна, миша).

% Браки
married(иван, мария).
married(павел, ольга).
married(андрей, анна).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandfather, Grandchild) :- father(Grandfather, Parent), parent(Parent, Grandchild).
grandmother(Grandmother, Grandchild) :- mother(Grandmother, Parent), parent(Parent, Grandchild).
sibling(X, Y) :- parent(Parent, X), parent(Parent, Y), X \= Y.
brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).