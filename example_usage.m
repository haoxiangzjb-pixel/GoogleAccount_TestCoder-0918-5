% 示例：使用solve_linear_system函数求解线性方程组
% 方程组：
% 3x + 2y - z = 1
% 2x - 2y + 4z = -2
% -x + 0.5y - z = 0

% 定义系数矩阵A和常数向量b
A = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b = [1; -2; 0];

% 调用求解函数
x = solve_linear_system(A, b);

% 显示结果
fprintf('线性方程组的解为:\n');
fprintf('x = %.4f\n', x(1));
fprintf('y = %.4f\n', x(2));
fprintf('z = %.4f\n', x(3));

% 验证解的正确性
residual = A * x - b;
fprintf('\n验证 (A*x - b): \n');
fprintf('%.2e\n', residual);

% 示例2：测试奇异矩阵的情况
fprintf('\n--- 测试奇异矩阵 ---\n');
A2 = [1, 2; 2, 4];  % 奇异矩阵 (行列式为0)
b2 = [3; 6];
x2 = solve_linear_system(A2, b2);
fprintf('奇异矩阵的解: [%.4f, %.4f]\n', x2(1), x2(2));

% 示例3：测试非方阵的情况
fprintf('\n--- 测试非方阵 ---\n');
A3 = [1, 1; 1, 2; 1, 3];  % 超定系统 (3x2)
b3 = [2; 3; 4];
x3 = solve_linear_system(A3, b3);
fprintf('超定系统的最小二乘解: [%.4f, %.4f]\n', x3(1), x3(2));