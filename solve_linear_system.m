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
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵A不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数，判断是否病态
    cond_num = cond(A);
    if cond_num > 1e12
        warning('矩阵A条件数很大，可能病态，解可能不准确');
    end
    
    % 使用左除法求解线性方程组
    solution = A \ b;
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning('解的残差较大，可能不准确。残差为: %f', residual);
    end
    
    fprintf('线性方程组求解完成\n');
    fprintf('解向量为: [');
    for i = 1:length(solution)
        fprintf('%.6f', solution(i));
        if i ~= length(solution)
            fprintf(', ');
        end
    end
    fprintf(']\n');
    fprintf('残差 (Ax-b的范数): %.2e\n', residual);
end