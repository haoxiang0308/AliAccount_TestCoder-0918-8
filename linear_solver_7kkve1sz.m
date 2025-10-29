function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
% 输出:
%   x - 方程组的解向量
%   info - 求解信息结构体，包含:
%     - status: 'success', 'singular', 'ill_conditioned'
%     - message: 描述信息
%     - condition_number: 矩阵A的条件数

    % 初始化info结构体
    info.status = '';
    info.message = '';
    info.condition_number = cond(A);
    
    % 检查输入矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= n
        error('常数向量b的长度必须与矩阵A的列数相等');
    end
    
    % 检查矩阵是否接近奇异
    if info.condition_number > 1e12
        info.status = 'ill_conditioned';
        info.message = '警告: 矩阵接近奇异，解可能不稳定';
        % 尝试使用伪逆求解
        x = pinv(A) * b;
    elseif det(A) == 0
        info.status = 'singular';
        info.message = '错误: 矩阵奇异，方程组无唯一解';
        x = [];
    else
        info.status = 'success';
        info.message = '方程组求解成功';
        % 使用高斯消元法求解
        x = A \ b;
    end
    
    % 验证解的正确性
    if ~isempty(x)
        residual = norm(A * x - b);
        if residual > 1e-10
            info.message = [info.message, ', 但解的精度较低(残差: ', num2str(residual), ')'];
        end
    end
end

% 示例用法函数
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 普通线性方程组
    fprintf('\n示例1: 普通线性方程组\n');
    A1 = [2, 1, 1; 1, 3, 2; 1, 0, 0];
    b1 = [4; 5; 1];
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('系数矩阵 A1:\n');
    disp(A1);
    fprintf('常数向量 b1:\n');
    disp(b1);
    fprintf('解向量 x1:\n');
    disp(x1);
    fprintf('求解信息: %s\n', info1.message);
    
    % 示例2: 病态矩阵
    fprintf('\n示例2: 病态矩阵\n');
    A2 = [1, 2, 3; 4, 5, 6; 7, 8, 9.0001];  % 接近奇异的矩阵
    b2 = [1; 2; 3];
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('系数矩阵 A2:\n');
    disp(A2);
    fprintf('常数向量 b2:\n');
    disp(b2);
    fprintf('解向量 x2:\n');
    disp(x2);
    fprintf('求解信息: %s\n', info2.message);
    
    % 示例3: 奇异矩阵
    fprintf('\n示例3: 奇异矩阵\n');
    A3 = [1, 2; 2, 4];  % 行列式为0的矩阵
    b3 = [1; 2];
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('系数矩阵 A3:\n');
    disp(A3);
    fprintf('常数向量 b3:\n');
    disp(b3);
    fprintf('解向量 x3:\n');
    disp(x3);
    fprintf('求解信息: %s\n', info3.message);
end