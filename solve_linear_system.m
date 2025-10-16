function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
%
% Output:
%   solution - solution vector (n x 1) such that Ax = b
%

    % Check if A is square
    [rows, cols] = size(A);
    if rows ~= cols
        error('Matrix A must be square');
    end
    
    % Check if dimensions of A and b are compatible
    if rows ~= length(b)
        error('Dimensions of A and b are incompatible');
    end
    
    % Check if matrix is singular
    if rcond(A) < eps
        warning('Matrix is close to singular, solution may be inaccurate');
    end
    
    % Solve the linear system
    solution = A \ b;
end