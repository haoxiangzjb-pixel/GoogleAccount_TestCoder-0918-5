function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵不是方阵，可能没有唯一解');
    end
    
    % 检查矩阵的行列式（仅对方阵）
    if m == n
        detA = det(A);
        if abs(detA) < 1e-10
            warning('矩阵接近奇异，可能没有唯一解或解不稳定');
        end
    end
    
    % 求解线性方程组
    try
        solution = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        error(['求解过程中出现错误: ', ME.message]);
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    residual_norm = norm(residual);
    
    if residual_norm > 1e-10
        warning(['解的残差较大: ', num2str(residual_norm)]);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量为: [');
    fprintf('%f ', solution);
    fprintf(']\n');
    fprintf('残差范数: %f\n', residual_norm);
end