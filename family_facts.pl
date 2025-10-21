% База фактов Prolog о семье

% Предикаты для родительских отношений
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, ekaterina).
parent(maria, alexei).
parent(ivan, oleg).
parent(ivan, svetlana).
parent(ivan, dmitri).

% Пол
male(petr).
male(ivan).
male(alexei).
male(oleg).
male(dmitri).

female(anna).
female(maria).
female(ekaterina).
female(svetlana).

% Брак
married(anna, petr).
married(petr, anna).
married(maria, sergei).
married(sergei, maria).
married(ivan, natalia).
married(natalia, ivan).

% Дедушки и бабушки
grandparent(anna, ekaterina).
grandparent(anna, alexei).
grandparent(anna, oleg).
grandparent(anna, svetlana).
grandparent(anna, dmitri).
grandparent(petr, ekaterina).
grandparent(petr, alexei).
grandparent(petr, oleg).
grandparent(petr, svetlana).
grandparent(petr, dmitri).

% Дяди и тети
uncle(ivan, ekaterina).
uncle(ivan, alexei).
aunt(maria, oleg).
aunt(maria, svetlana).
aunt(maria, dmitri).

% Сiblings
sibling(maria, ivan).
sibling(ivan, maria).
sibling(oleg, svetlana).
sibling(oleg, dmitri).
sibling(svetlana, dmitri).
sibling(ekaterina, alexei).