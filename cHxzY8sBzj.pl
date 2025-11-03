% База фактов о семье

% Пол
male(иван).
male(пётр).
male(сергей).
male(андрей).
female(мария).
female(анна).
female(ольга).
female(екатерина).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(анна, андрей).
parent(анна, екатерина).

% Браки
married(иван, мария).
married(пётр, анна).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandfather, Grandchild) :- male(Grandfather), parent(Grandfather, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- female(Grandmother), parent(Grandmother, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Brother, Sibling) :- male(Brother), sibling(Brother, Sibling).
sister(Sister, Sibling) :- female(Sister), sibling(Sister, Sibling).