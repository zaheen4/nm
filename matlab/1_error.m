true_value = input('Enter true value: ');
approx_value = input('Enter approximate value: ');

absolute_error   = abs(true_value - approx_value);
relative_error   = absolute_error / abs(true_value);
percentage_error = relative_error * 100;
accuracy         = 100 - percentage_error;

fprintf('\nAbsolute Error   = %.6f\n', absolute_error);
fprintf('Relative Error   = %.6f\n', relative_error);
fprintf('Percentage Error = %.6f%%\n', percentage_error);
fprintf('Accuracy         = %.6f%%\n', accuracy);
