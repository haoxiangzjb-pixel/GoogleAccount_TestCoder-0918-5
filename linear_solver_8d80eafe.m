function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves a linear system of equations Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   x - solution vector (n x 1)

% Check if the inputs are valid
if size(A, 1) ~= size(A, 2)
    error('Matrix A must be square');
end

if size(A, 1) ~= length(b)
    error('Matrix A and vector b dimensions do not match');
end

% Check if the matrix is singular
if rcond(A) < eps
    warning('Matrix is close to singular, solution may be inaccurate');
end

% Solve the linear system Ax = b
x = A \ b;

% Optional: Verify the solution
residual = norm(A * x - b);
if residual > 1e-10
    warning('Residual is large: %f', residual);
end

fprintf('Linear system solved successfully.\n');
fprintf('Residual (A*x - b): %e\n', residual);

end