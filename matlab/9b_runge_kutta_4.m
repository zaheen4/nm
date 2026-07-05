f = @(x) 3*x^2 + 1;

x0 = input('Enter initial x: ');
y0 = input('Enter initial y: ');
target = input('Enter target x: ');
h = input('Enter step size h: ');

x = x0;
y = y0;

while x < target
    k1 = h * f(x);
    k2 = h * f(x + h/2);
    k3 = h * f(x + h/2);
    k4 = h * f(x + h);

    y = y + (k1 + 2*k2 + 2*k3 + k4) / 6;
    x = x + h;
end

fprintf('Result = %.6f\n', y);