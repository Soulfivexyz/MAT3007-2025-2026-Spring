M = 100;
C = [7, M, M, 12, M, M, 9, M;
     M, 8, M, M, 10, M, M, 6;
     13, M, 9, M, M, 11, M, M;
     M, 12, M, 8, M, M, 14, M;
     M, M, 12, M, 7, M, M, 9;
     10, M, M, 13, M, 8, M, M;
     M, 9, M, M, 12, M, 6, M;
     M, M, 7, M, M, 10, M, 11];


V = ones(8, 1);  
VT = V';


prob = optimproblem('ObjectiveSense', 'minimize')


X = optimvar('X', 8, 8, 'Type', 'continuous', 'LowerBound', 0, 'UpperBound', 1);


prob.Objective = VT * (C .* X )* V;

prob.Constraints.col_sum1 = sum(X, 1) == 1;


prob.Constraints.row_sum1 = sum(X, 2) == 1;




initial_guess.X = 0.1 * ones(8, 8);  


options = optimoptions('linprog', 'Display', 'iter');
[sol, fval, exitflag, output] = solve(prob, initial_guess, 'Options', options);


if exitflag > 0
    disp('success');
    X_opt = sol.X;
    disp('optimize solutuion X:');
    disp(X_opt);
    disp(['optimize value: ', num2str(fval)]);
else
    disp('fail');
    disp(output.message);
end


