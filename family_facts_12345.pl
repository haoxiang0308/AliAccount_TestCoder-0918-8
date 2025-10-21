% Family facts database in Prolog

% Facts about parents and children
parent(alex, bob).
parent(alex, carol).
parent(betty, bob).
parent(betty, carol).
parent(bob, dan).
parent(bob, eve).
parent(carol, frank).
parent(carol, grace).
parent(dan, helen).
parent(eve, ian).

% Facts about gender
male(alex).
male(bob).
male(dan).
male(frank).
male(ian).

female(betty).
female(carol).
female(eve).
female(grace).
female(helen).

% Rules derived from facts
father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).
grandparent(G, C) :- parent(G, X), parent(X, C).
grandfather(G, C) :- grandparent(G, C), male(G).
grandmother(G, C) :- grandparent(G, C), female(G).
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.
brother(B, S) :- sibling(B, S), male(B).
sister(S, Sib) :- sibling(S, Sib), female(S).