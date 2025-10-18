% База фактов о семье (Family facts database in Prolog)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(clara).
female(diana).
female(elena).

% Родители (parent(родитель, ребенок))
parent(alex, bob).
parent(alex, clara).
parent(anna, bob).
parent(anna, clara).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, diana).
parent(clara, diana).

% Удовлетворяет симметричным отношениям брака
married(alex, anna).
married(anna, alex).
married(bob, beth).
married(beth, bob).
married(charlie, clara).
married(clara, charlie).

% Правила

% Отец - мужчина, которая является родителем
father(Father, Child) :- male(Father), parent(Father, Child).

% Мать - женщина, которая является родителем
mother(Mother, Child) :- female(Mother), parent(Mother, Child).

% Ребенок
child(Child, Parent) :- parent(Parent, Child).

% Сын
son(Child, Parent) :- male(Child), parent(Parent, Child).

% Дочь
daughter(Child, Parent) :- female(Child), parent(Parent, Child).

% Брат - мужчина с теми же родителями
brother(Sibling, Person) :- male(Sibling), 
    parent(P, Sibling), 
    parent(P, Person), 
    Sibling \= Person.

% Сестра - женщина с теми же родителями
sister(Sibling, Person) :- female(Sibling), 
    parent(P, Sibling), 
    parent(P, Person), 
    Sibling \= Person.

% Дедушка - отец одного из родителей
grandfather(Grandfather, Grandchild) :- male(Grandfather), 
    parent(Grandfather, Parent), 
    parent(Parent, Grandchild).

% Бабушка - мать одного из родителей
grandmother(Grandmother, Grandchild) :- female(Grandmother), 
    parent(Grandmother, Parent), 
    parent(Parent, Grandchild).

% Двоюродный брат
cousin(X, Y) :- parent(P1, X), parent(P2, Y), 
    (brother(P1, P2); sister(P1, P2); 
     (P1 \= P2, parent(GP, P1), parent(GP, P2))).

% Сыновья и дочери для конкретного родителя
children_of_parent(Parent, Children) :- findall(Child, parent(Parent, Child), Children).