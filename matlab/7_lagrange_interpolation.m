n = input('Enter number of data points: ');

x = [];
y = [];

for i = 1:n
    x(i) = input(sprintf('Enter x(%d): ', i));
    y(i) = input(sprintf('Enter y(%d): ', i));
end

x_p = input('Enter the value of x to interpolate: ');

y_p = 0;

% Lagrange Interpolation
for i = 1:n
    p = 1;
    for j = 1:n
        if i ~= j
            p = p * (x_p - x(j)) / (x(i) - x(j));
        end
    end
    y_p = y_p + p * y(i);
end

fprintf('Interpolated value at x = %f is y = %f\n', x_p, y_p);