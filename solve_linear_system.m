function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵A不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < eps
        warning('矩阵A接近奇异，解可能不准确');
        x = A \ b;  % 使用最小二乘解
    else
        x = A \ b;  % 使用MATLAB内置的求解器
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    fprintf('解的残差: %e\n', residual);
end

% 示例用法
function demo()
    % 示例：求解方程组
    % 2x + 3y = 7
    % 4x - y = 1
    A = [2, 3; 4, -1];
    b = [7; 1];
    
    fprintf('求解线性方程组:\n');
    fprintf('2x + 3y = 7\n');
    fprintf('4x - y = 1\n');
    
    x = solve_linear_system(A, b);
    fprintf('解为: x = %.4f, y = %.4f\n', x(1), x(2));
end