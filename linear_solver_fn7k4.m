function result = linear_solver_fn7k4(A, b)
% LINEAR_SOLVER_FN7K4 Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
%
% Output:
%   result - solution vector (n x 1) such that Ax = b
%

    % Validate inputs
    [m, n] = size(A);
    if m ~= n
        error('Coefficient matrix A must be square');
    end
    
    if length(b) ~= m
        error('The number of equations (rows of A) must match the number of unknowns (length of b)');
    end
    
    % Check for singular matrix
    detA = det(A);
    if abs(detA) < eps
        warning('Matrix is singular or nearly singular. Solution may not be accurate.');
    end
    
    % Solve the system using left division
    result = A \ b;
    
    % Verify the solution (optional)
    residual = norm(A * result - b);
    if residual > 1e-10
        warning('The computed solution has a large residual: %e', residual);
    end
end