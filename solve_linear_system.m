function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确或不存在');
            x = A \ b; % 使用最小二乘解
        else
            x = A \ b; % 使用MATLAB内置求解器
        end
    elseif m > n
        % 超定系统（方程多于未知数），使用最小二乘解
        fprintf('系统为超定系统，返回最小二乘解\n');
        x = A \ b;
    else
        % 欠定系统（方程少于未知数），使用最小范数解
        fprintf('系统为欠定系统，返回最小范数解\n');
        x = A \ b;
    end
end

% 示例用法
function demo()
    fprintf('线性方程组求解示例：\n');
    
    % 示例1: 3x3系统
    A1 = [2, 1, 1;
          1, 3, 2;
          1, 0, 0];
    b1 = [4; 5; 1];
    
    fprintf('示例1:\n');
    fprintf('系数矩阵A:\n');
    disp(A1);
    fprintf('常数向量b:\n');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量x:\n');
    disp(x1);
    
    % 验证解
    fprintf('验证 A*x = b:\n');
    disp(A1 * x1);
    fprintf('实际b:\n');
    disp(b1);
    fprintf('误差: %f\n', norm(A1 * x1 - b1));
    
    % 示例2: 奇异矩阵
    fprintf('\n示例2 (奇异矩阵):\n');
    A2 = [1, 2;
          2, 4];  % 行2是行1的两倍，矩阵奇异
    b2 = [3; 6];
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解向量x (奇异矩阵情况):\n');
    disp(x2);
    
    % 示例3: 超定系统
    fprintf('\n示例3 (超定系统):\n');
    A3 = [1, 1;
          1, 2;
          1, 3];  % 3个方程，2个未知数
    b3 = [2; 3; 4];
    
    x3 = solve_linear_system(A3, b3);
    fprintf('最小二乘解:\n');
    disp(x3);
end