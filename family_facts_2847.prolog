% База фактов Prolog о семье

% Семейные отношения
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitry).
parent(maria, elena).
parent(ivan, alex).
parent(ivan, svetlana).
parent(dmitry, ksenia).
parent(dmitry, mikhail).
parent(alex, oleg).
parent(alex, natalia).

% Пол
male(petr).
male(ivan).
male(dmitry).
male(alex).
male(oleg).
male(mikhail).

female(anna).
female(maria).
female(elena).
female(svetlana).
female(ksenia).
female(natalia).

% Возраст
age(anna, 65).
age(petr, 68).
age(maria, 42).
age(ivan, 45).
age(dmitry, 22).
age(elena, 19).
age(alex, 20).
age(svetlana, 17).
age(ksenia, 3).
age(mikhail, 5).
age(oleg, 1).
age(natalia, 40).

% Место жительства
lives_in(anna, moscow).
lives_in(petr, moscow).
lives_in(maria, st_petersburg).
lives_in(ivan, novosibirsk).
lives_in(dmitry, st_petersburg).
lives_in(elena, st_petersburg).
lives_in(alex, kazan).
lives_in(svetlana, novosibirsk).
lives_in(ksenia, st_petersburg).
lives_in(mikhail, st_petersburg).
lives_in(oleg, kazan).
lives_in(natalia, kazan).

% Брак
married(anna, petr).
married(maria, dmitry).
married(ivan, natalia).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Bro, Sib) :- sibling(Bro, Sib), male(Bro).
sister(Sis, Sib) :- sibling(Sis, Sib), female(Sis).