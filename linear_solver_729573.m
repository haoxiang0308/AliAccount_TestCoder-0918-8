function x = linear_solver_729573(A, b)
% LINEAR_SOLVER_729573 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = linear_solver_729573(A, b);

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，将使用最小二乘法求解');
        x = A \ b;
    else
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('矩阵A接近奇异，解可能不准确');
            x = A \ b;
        else
            % 使用左除运算符求解线性方程组
            x = A \ b;
        end
    end
end