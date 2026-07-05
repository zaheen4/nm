f = @(x) 3*x^2 + 1;

x0 = input('Enter initial x: ');
y0 = input('Enter initial y: ');
target = input('Enter target x: ');
h = input('Enter step size h: ');

x = x0;
y = y0;

while x < target
    y = y + h * f(x);
    x = x + h;
end

fprintf('Result = %.6f\n', y);
