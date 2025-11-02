% Prolog predicate to check if a number is even
% Usage: is_even(Number)
is_even(Number) :-
    Number mod 2 =:= 0.

% Alternative implementation using recursion for educational purposes
% is_even(0).
% is_even(Number) :-
%     Number > 0,
%     Number2 is Number - 2,
%     is_even(Number2).
% is_even(Number) :-
%     Number < 0,
%     Number2 is Number + 2,
%     is_even(Number2).