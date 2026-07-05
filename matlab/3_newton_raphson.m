f  = @(x) exp(-x) - x;
fp = @(x) -exp(-x) - 1;

x_i = input('Enter initial guess: ');

for i = 1:100
    x_new = x_i - f(x_i) / fp(x_i);
    error = abs((x_new - x_i) / x_new) * 100;

    if (error <= 1.0)
        break;
    end
    x_i = x_new;
end

fprintf('root = %.4f\n', x_new);
fprintf('step = %d\n', i);

