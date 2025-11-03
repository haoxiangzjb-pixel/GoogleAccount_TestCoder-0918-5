% 随机生成的MATLAB脚本，演示线性方程组求解
fprintf('运行线性方程组求解示例\\n');

% 示例1: 三元线性方程组
% 2x + 3y + z = 1
% x + 4y + 2z = 2
% 3x + y + z = 3
A1 = [2, 3, 1; 1, 4, 2; 3, 1, 1];
b1 = [1; 2; 3];

fprintf('\\n示例1: 求解三元线性方程组\\n');
fprintf('系数矩阵A:\\n');
disp(A1);
fprintf('常数向量b:\\n');
disp(b1);

% 调用求解函数
x1 = solve_linear_system(A1, b1);

% 验证解
fprintf('验证解: A*x = ');
result1 = A1 * x1;
disp(result1');
fprintf('原向量b = ');
disp(b1');

% 示例2: 二元线性方程组
% 3x + 2y = 7
% x + 4y = 6
A2 = [3, 2; 1, 4];
b2 = [7; 6];

fprintf('\\n示例2: 求解二元线性方程组\\n');
fprintf('系数矩阵A:\\n');
disp(A2);
fprintf('常数向量b:\\n');
disp(b2);

% 调用求解函数
x2 = solve_linear_system(A2, b2);

% 验证解
fprintf('验证解: A*x = ');
result2 = A2 * x2;
disp(result2');
fprintf('原向量b = ');
disp(b2');

fprintf('\\n所有示例运行完成\\n');