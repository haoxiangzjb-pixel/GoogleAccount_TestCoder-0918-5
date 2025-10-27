% База фактов о семье (Family Facts Database)

% Предикаты для обозначения пола
male(igor).
male(alex).
male(maksim).
male(sergey).
male(artem).
male(denis).

female(anna).
female(maria).
female(olga).
female(natalia).
female(ekaterina).
female(victoria).

% Семейные отношения (parent/child)
parent(igor, alex).
parent(anna, alex).
parent(igor, maksim).
parent(anna, maksim).
parent(maksim, sergey).
parent(olga, sergey).
parent(maksim, artem).
parent(olga, artem).
parent(alex, denis).
parent(maria, denis).
parent(alex, victoria).
parent(maria, victoria).

% Браки (если нужно)
married(igor, anna).
married(maksim, olga).
married(alex, maria).

% Правила для определения отношений
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).

% Брат и сестра
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- male(Person), sibling(Person, Sibling).
sister(Person, Sibling) :- female(Person), sibling(Person, Sibling).

% Дедушка и бабушка
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, X), parent(X, Grandchild).
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, X), parent(X, Grandchild).

% Дядя и тетя
uncle(Uncle, Person) :- male(Uncle), parent(X, Person), sibling(Uncle, X).
aunt(Aunt, Person) :- female(Aunt), parent(X, Person), sibling(Aunt, X).