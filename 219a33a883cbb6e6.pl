% Family facts in Prolog
% Parents
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Mother relationships
mother(liz, bob).
mother(ann, pat).
mother(pat, jim).

% Father relationships
father(tom, bob).
father(tom, liz).
father(bob, ann).
father(bob, pat).
father(pat, jim).

% Gender
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Grandparent relationships
grandparent(tom, ann).
grandparent(tom, pat).
grandparent(tom, jim).
grandparent(bob, jim).

% Sibling relationships
sibling(bob, liz).
sibling(ann, pat).
sibling(pat, ann).

% Uncle/Aunt relationships
uncle_or_aunt(liz, ann).
uncle_or_aunt(liz, pat).
