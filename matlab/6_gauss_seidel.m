% Augmented matrix [A | b]
A = zeros(3, 4);

for r = 1:3
    fprintf('Equation %d:\n', r);
    A(r, 1) = input('x1 coefficient: ');
    A(r, 2) = input('x2 coefficient: ');
    A(r, 3) = input('x3 coefficient: ');
    A(r, 4) = input('RHS: ');
end

x = zeros(3, 1);

for iter = 1:100
    x_old = x;

    % Gauss-Seidel — always use the newest values
    x(1) = (A(1, 4) - A(1, 2) * x(2) - A(1, 3) * x(3)) / A(1, 1);
    x(2) = (A(2, 4) - A(2, 3) * x(3) - A(2, 1) * x(1)) / A(2, 2);
    x(3) = (A(3, 4) - A(3, 1) * x(1) - A(3, 2) * x(2)) / A(3, 3);

    error = max(abs((x - x_old) ./ x)) * 100;

    if error <= 1
        fprintf('Converged at iteration %d\n', iter);
        break;
    end
end

fprintf('\nSolutions:\n');
fprintf('x1 = %.4f\n', x(1));
fprintf('x2 = %.4f\n', x(2));
fprintf('x3 = %.4f\n', x(3));
