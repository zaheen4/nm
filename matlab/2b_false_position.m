f = @(x) x^2 - 3;

a = input('Enter a: ');
b = input('Enter b: ');
c_prev = 0;

for i = 1:100
    fa = f(a);
    fb = f(b);
    c = ((a * fb) - (b * fa)) / (fb - fa);
    fc = f(c);

    error = abs((c - c_prev) / c) * 100;

    if (error <= 1)
        break;
    end

    if ((fa * fc) < 0)
        b = c;
    else
        a = c;
    end
    c_prev = c;
end

fprintf('root = %.4f\n', c);
fprintf('step = %d\n', i);
