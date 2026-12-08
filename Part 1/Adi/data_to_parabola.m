function [coefficients, error] = FitParabola(x, y_m, sigma_y_m)
    n= width(x);
    C = zeros(n, 3);
    for i = 1:n
        C(i, 1) = 1;
        C(i, 2) = x(i);
        C(i, 3) = x(i) ^ 2;
    end
    V_y = diag(sigma_y_m .^ 2);
    a = inv(transpose(C) * inv(V_y) * C) * transpose(C) * inv(V_y) * transpose(y_m);
    V_a = inv(transpose(C) * inv(V_y) * C);
    coefficients = a;
    error = V_a;
end

a = -1;
b = 4;
c = 5;

% clean parabola
n = 100;
x = linspace(-10, 14, n);
y = a .* x .^ 2 + b .* x + c;

% measured parabola
y_m = y + 0.1 .* y .* (2 .* rand(1, n) - 1);
sigma_y_m = 0.1 .* y;

% errorbar(x, y_m, sigma_y_m, 'LineStyle','none');

[a, V_a] = FitParabola(x, y_m, sigma_y_m);
a = flip(a);

sigma_a = flip(sqrt(diag(V_a)));
y_fit = a(1) .* x .^2 + a(2) .* x + a(3);


% plots both y_m and y_fit on the same axis
hold on
errorbar(x, y_m, sigma_y_m,'LineStyle','none');
plot(x, y_fit);
hold off

a = -1;
b = 4;
c = 5;

% clean parabola
n = 100;
x = linspace(-10, 14, n);
y = a .* x .^ 2 + b .* x + c;

a = [];
b = [];
c = [];
error = [];
for index = 1:10000
    y_m = y + 0.1 .* y .* (2 .* rand(1, n) - 1);
    sigma_y_m = 0.1 .* y;

    [coef, V_coef] = FitParabola(x, y_m, sigma_y_m);
    coef = flip(coef);
    error = flip(sqrt(diag(V_coef)));

    a(index) = coef(1);
    b(index) = coef(2);
    c(index) = coef(3);
end

h = histogram(a);
xlabel('Value of a');
ylabel('Probability to get a');
title('Histogram of the x^2 coefficient for 10^4 runs');
