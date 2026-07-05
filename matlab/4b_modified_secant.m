f = @(x) exp(-x) - x;

current = 1;
delta = 0.01;
previous = 0;

for i = 1:100
    step_size = current * delta;
    perturbed = current + step_size;

    f_current = f(current);
    f_perturbed = f(perturbed);

    next = current - (step_size * f_current) / (f_perturbed - f_current);

    error = abs((next - previous) / next) * 100;
    if (error <= 1)
        break;
    end

    previous = next;
    current = next;
end

fprintf('root = %.4f\n', next);
fprintf('step = %d\n', i);
