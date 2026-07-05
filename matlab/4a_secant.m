f = @(x) exp(-x) - x;

x_lower = input('Enter x_lower: ');
x_upper = input('Enter x_upper: ');
tolerance = input('Enter tolerance (%): ');

for i = 1:100
    f_upper = f(x_upper);
    f_lower = f(x_lower);

    new_x = (x_lower * f_upper - f_lower * x_upper) / (f_upper - f_lower);

    error = abs((new_x - x_upper) / new_x) * 100;

    if (error <= tolerance)
        break;
    end

    x_lower = x_upper;
    x_upper = new_x;
end

fprintf('Root = %.6f\n', x_upper);
