% 示例：使用solve_linear_system函数求解线性方程组
% 方程组：
% 2x + 3y = 7
% 4x + y = 9

% 定义系数矩阵A和常数向量b
A = [2, 3;
     4, 1];
b = [7; 9];

% 调用函数求解
solution = solve_linear_system(A, b);

% 验证解
fprintf('验证: A * solution = ');
result = A * solution;
fprintf('[%f, %f]^T\n', result(1), result(2));
fprintf('而 b = [%f, %f]^T\n', b(1), b(2));

% 另一个例子：三元线性方程组
% x + 2y + 3z = 14
% 2x + y + z = 8
% 3x + y + 2z = 11

fprintf('\n\n=== 第二个例子 ===\n');
A2 = [1, 2, 3;
      2, 1, 1;
      3, 1, 2];
b2 = [14; 8; 11];

solution2 = solve_linear_system(A2, b2);

% 验证解
fprintf('验证: A2 * solution2 = ');
result2 = A2 * solution2;
fprintf('[%f, %f, %f]^T\n', result2(1), result2(2), result2(3));
fprintf('而 b2 = [%f, %f, %f]^T\n', b2(1), b2(2), b2(3));