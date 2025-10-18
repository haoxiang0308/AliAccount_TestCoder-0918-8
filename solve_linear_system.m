function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数：系数矩阵A和常数向量b');
    end
    
    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须等于常数向量b的长度');
    end
    
    % 检查矩阵是否为方阵
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵A不是方阵，使用最小二乘法求解');
        x = A \ b;  % 使用最小二乘法
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵A接近奇异，解可能不准确');
            x = A \ b;
        else
            % 使用高斯消元法求解
            x = A \ b;
        end
    end
end