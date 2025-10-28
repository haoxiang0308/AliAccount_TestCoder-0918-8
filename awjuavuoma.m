function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2 1; 1 -1];
%   b = [3; 0];
%   x = solveLinearSystem(A, b);
%   结果 x = [1; 1]，因为 2*1 + 1*1 = 3 和 1*1 - 1*1 = 0

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵 A 的行数必须等于向量 b 的长度');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵是否奇异
    if rcond(A) < eps
        warning('矩阵接近奇异，解可能不准确');
    end
    
    % 求解线性方程组 Ax = b
    x = A \ b;  % 使用MATLAB的左除运算符求解
    
    % 验证解的正确性（可选）
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的残差较大: %f', residual);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量 x = \n');
    disp(x);
    fprintf('验证: A*x - b = \n');
    disp(A*x - b);
end