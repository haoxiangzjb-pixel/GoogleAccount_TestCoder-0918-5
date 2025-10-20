function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解
%   info - 求解信息结构体，包含解的状态

    % 初始化信息结构体
    info.success = true;
    info.method = '';
    info.condition_number = cond(A);
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能有多解或无解');
        % 使用最小二乘法求解
        x = A \ b;
        info.method = 'least_squares';
    else
        % 检查矩阵是否奇异或接近奇异
        if rcond(A) < eps
            info.success = false;
            info.method = 'matrix_is_singular';
            info.solution_type = 'no_unique_solution';
            
            % 尝试使用伪逆求解
            x = pinv(A) * b;
            warning('矩阵接近奇异，使用伪逆求解');
        else
            % 使用MATLAB内置的左除运算符求解
            x = A \ b;
            info.method = 'gaussian_elimination';
        end
    end
    
    % 验证解的准确性
    residual = norm(A * x - b);
    info.residual = residual;
    
    if residual > 1e-10
        info.solution_accuracy = 'low';
        warning('解的精度可能较低，残差为: %f', residual);
    else
        info.solution_accuracy = 'high';
    end
end

% 示例用法
function example_usage()
    % 示例1: 简单的3x3线性方程组
    fprintf('示例1: 求解三元线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [2; 5; 1];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('解: x = [%.4f, %.4f, %.4f]\n', x1(1), x1(2), x1(3));
    fprintf('方法: %s\n', info1.method);
    fprintf('残差: %.2e\n\n', info1.residual);
    
    % 示例2: 奇异矩阵
    fprintf('示例2: 求解奇异矩阵方程组\n');
    A2 = [1, 2; 2, 4];  % 奇异矩阵
    b2 = [3; 6];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('解: x = [%.4f, %.4f]\n', x2(1), x2(2));
    fprintf('方法: %s\n', info2.method);
    fprintf('残差: %.2e\n\n', info2.residual);
    
    % 示例3: 超定方程组（最小二乘解）
    fprintf('示例3: 求解超定方程组（最小二乘解）\n');
    A3 = [1, 1; 2, 1; 3, 1];  % 3x2矩阵
    b3 = [1; 2; 2];
    
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('解: x = [%.4f, %.4f]\n', x3(1), x3(2));
    fprintf('方法: %s\n', info3.method);
    fprintf('残差: %.2e\n', info3.residual);
end