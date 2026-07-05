f = @(x) exp(x);

a = input('lower limit: ');
b = input('upper limit: ');

% ∫ f(x) dx ≈ (b-a)/6 × [f(a) + 4f(midpoint) + f(b)]
h = (b - a) / 2;
midpoint = a + h;
exact = integral(f, a, b);
approx = ((b - a) / 6) * (f(a) + 4 * f(midpoint) + f(b));
error = (approx - exact) / approx * 100;

fprintf('Exact  = %.6f\n', exact);
fprintf('Approx = %.6f\n', approx);
fprintf('Error  = %.6f%%\n', error);

