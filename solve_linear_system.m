function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   solution - the solution vector x (n x 1)

% Check if A is square
[rows, cols] = size(A);
if rows ~= cols
    error('Matrix A must be square');
end

% Check if dimensions match
if length(b) ~= rows
    error('Dimensions of A and b do not match');
end

% Check if matrix is singular
if rcond(A) < eps
    warning('Matrix is close to singular, results may be inaccurate');
end

% Solve the linear system
solution = A \ b;

% Display results
fprintf('Linear system solution:\n');
for i = 1:length(solution)
    fprintf('x_%d = %.6f\n', i, solution(i));
end

end