% 数据
v = [2, 1, 3, 2, 1, 4, 2];
a = [2, 0.5, 0.5, 0.1, 0.5, 1, 1.5];
C = [3, 2];
n = 7; m = 2;

% 变量顺序: x_11, x_12, x_21, x_22, ..., x_71, x_72 (共14个)
% x_{i1} = item i 在 knapsack 1, x_{i2} = item i 在 knapsack 2

%% 构建目标函数 (最大化转为最小化: -f)
f = -repmat(v', 1, m);  % 7x2矩阵
f = f(:);  % 转为14x1列向量

%% 约束条件
% 1. 容量约束: 对每个knapsack j, sum_i a_i * x_{ij} <= C_j
A_cap = zeros(m, n*m);
for j = 1:m
    for i = 1:n
        A_cap(j, (i-1)*m + j) = a(i);
    end
end
b_cap = C';

% 2. 每个item最多选一个: 对每个i, x_{i1} + x_{i2} <= 1
A_item = zeros(n, n*m);
for i = 1:n
    A_item(i, (i-1)*m + 1) = 1;
    A_item(i, (i-1)*m + 2) = 1;
end
b_item = ones(n, 1);

% 合并约束
A = [A_cap; A_item];
b = [b_cap; b_item];

%% 求解 IP (使用intlinprog)
intcon = 1:(n*m);  % 所有变量都是整数
lb = zeros(n*m, 1);
ub = ones(n*m, 1);

[x_ip, fval_ip] = intlinprog(f, intcon, A, b, [], [], lb, ub);
optimal_ip = -fval_ip;  % 转回最大化

fprintf('=== IP 最优解 ===\n');
fprintf('最优值: %.4f\n', optimal_ip);
disp('变量取值 (行=item, 列=knapsack):');
disp(reshape(x_ip, m, n)');

