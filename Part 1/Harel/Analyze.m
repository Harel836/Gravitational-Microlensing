a = load("phot.dat");

t = transpose(a(:,1));
m = transpose(a(:,2));
sigma_m = transpose(a(:,3));

m0 = 20.479;
sigma_m0 = 0.008;

delta_m = m - m0;
sigma_delta_m = sigma_m + sigma_m0;

I = 10 .^ (-0.4 .* delta_m);
sigma_I = abs(-(0.4/log(10)) .* I .* sigma_delta_m);

t_i = t(1);
t = t - t_i;

len = width(t);
left_idx = 0;
right_idx = 0;

for i=1:len
    if I(i) > 6
        if left_idx == 0
            left_idx = i;
        end
        right_idx = i;
    end
end

x = t(left_idx:right_idx);
y_m = I(left_idx:right_idx);
sigma_y_m = sigma_I(left_idx:right_idx);

[var1,var2,var3,var4,var5,var6,var7] = getParams(x, y_m, sigma_y_m);
a = var1;
b = var2;
c = var3;
sigma_a = var4;
sigma_b = var5;
sigma_c = var6;
chi = var7;

fprintf('a = %g ± %g\n', a, sigma_a)
fprintf('b = %g ± %g\n', b, sigma_b)
fprintf('c = %g ± %g\n', c, sigma_c)
fprintf('chi^2 = %g\n', chi)
fprintf('Number of points: %g\n', width(x))

hold on

% errorbar(t, delta_m, sigma_delta_m, 'LineStyle', 'none')
% errorbar(t, I, sigma_I, 'LineStyle', 'none')

errorbar(x, y_m, sigma_y_m, 'LineStyle', 'none')

y = a * x.^2 + b * x + c;
plot(x, y, 'Color','b')

xlabel('t(days)')
ylabel('I/I*')
title('The magnitude as a function of time')
grid on

hold off