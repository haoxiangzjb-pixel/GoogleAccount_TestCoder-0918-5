% Predicate to check if a number is even
% even(+Number) - succeeds if Number is an even integer

even(Number) :-
    0 is Number mod 2.

% Examples of usage:
% ?- even(4).
% true.
%
% ?- even(5).
% false.
%
% ?- even(0).
% true.