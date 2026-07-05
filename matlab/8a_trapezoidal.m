f = @(x) x^3 + 1;

a = input('lower limit: ');
b = input('upper limit: ');

% ∫ f(x) dx ≈ (b-a)/2 × [f(a) + f(b)]
exact = integral(f, a, b);
approx = (b - a) / 2 * (f(a) + f(b));
error = (approx - exact) / approx * 100;

fprintf('Exact  = %.6f\n', exact);
fprintf('Approx = %.6f\n', approx);
fprintf('Error  = %.6f%%\n', error);
