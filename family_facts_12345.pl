% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(dmitriy, svetlana).
parent(alexei, taras).

% Предикаты для мужчин
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
male(taras).

% Предикаты для женщин
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).

% Предикаты для брака
married(anna, petr).
married(petr, anna).
married(maria, dmitriy).
married(dmitriy, maria).
married(ivan, olga).
married(olga, ivan).

% Правила

% Ребенок - это тот, у кого есть родитель
child(X, Y) :- parent(Y, X).

% Бабушка - это мать родителя
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% Дедушка - это отец родителя
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% Брат - это мужчина с теми же родителями
brother(X, Y) :- parent(Z, X), parent(Z, Y), male(X), X \= Y.

% Сестра - это женщина с теми же родителями
sister(X, Y) :- parent(Z, X), parent(Z, Y), female(X), X \= Y.

% Дядя - это брат родителя
uncle(X, Z) :- parent(Y, Z), brother(X, Y).

% Тетя - это сестра родителя или жена дяди
aunt(X, Z) :- parent(Y, Z), sister(X, Y).
aunt(X, Z) :- parent(Y, Z), brother(Y, W), married(X, W).