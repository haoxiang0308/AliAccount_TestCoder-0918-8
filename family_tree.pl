% База фактов о семье (Family facts database in Russian)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).
male(frank).

% Женщины
female(anna).
female(beth).
female(catherine).
female(diana).
female(elena).
female(fiona).

% Родительские отношения
parent(alex, bob).      % alex - родитель bob
parent(anna, bob).      % anna - родитель bob
parent(alex, catherine). % alex - родитель catherine
parent(anna, catherine). % anna - родитель catherine
parent(bob, david).     % bob - родитель david
parent(beth, david).    % beth - родитель david
parent(bob, elena).     % bob - родитель elena
parent(beth, elena).    % beth - родитель elena
parent(charlie, frank).  % charlie - родитель frank
parent(diana, frank).   % diana - родитель frank

% Правила
father(Father, Child) :- 
    parent(Father, Child), 
    male(Father).

mother(Mother, Child) :- 
    parent(Mother, Child), 
    female(Mother).

grandparent(GP, GC) :- 
    parent(GP, X), 
    parent(X, GC).

grandfather(GF, GC) :- 
    grandparent(GF, GC), 
    male(GF).

grandmother(GM, GC) :- 
    grandparent(GM, GC), 
    female(GM).

sibling(X, Y) :- 
    parent(Z, X), 
    parent(Z, Y), 
    X \= Y.

brother(Bro, Sib) :- 
    sibling(Bro, Sib), 
    male(Bro).

sister(Sis, Sib) :- 
    sibling(Sis, Sib), 
    female(Sis).

% Дополнительные отношения
spouse(alex, anna).
spouse(anna, alex).
spouse(bob, beth).
spouse(beth, bob).
spouse(charlie, diana).
spouse(diana, charlie).