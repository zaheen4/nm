% Augmented matrix [A | b]
A = zeros(3, 4);

for r = 1:3
    fprintf('Equation %d:\n', r);
    A(r, 1) = input('x1 coefficient: ');
    A(r, 2) = input('x2 coefficient: ');
    A(r, 3) = input('x3 coefficient: ');
    A(r, 4) = input('RHS: ');
end

% Forward elimination — make lower triangle zero
for pivot = 1:2
    for row = pivot + 1:3
        m = A(row, pivot) / A(pivot, pivot);
        A(row, :) = A(row, :) - m * A(pivot, :);
    end
end

% Back substitution
x = zeros(3, 1);
for row = 3:-1:1
    x(row) = (A(row, 4) - A(row, row + 1:3) * x(row + 1:3)) / A(row, row);
end

% Output
fprintf('\nSolutions:\n');
fprintf('x1 = %.4f\n', x(1));
fprintf('x2 = %.4f\n', x(2));
fprintf('x3 = %.4f\n', x(3));