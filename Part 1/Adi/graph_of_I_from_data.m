data = load("data.dat");

T_JD = data(:,1);
m = data(:,2);
sigma_m = data(:,3);
m_0 = 20.479;
sigma_m_0 = 0.008;

m_tot = m_0 - m;
sigma_m_tot = sigma_m + sigma_m_0;

% makes a figure of m_0-m as a function of T_JD with error sigma_m_tot
%errorbar(T_JD, m_tot, sigma_m_tot,'LineStyle','none');

% using I/I_0 = 10^(0.4 m_tot)
I_nor = 10 .^ (0.4 .* m_tot);

% error calculation for I_nor
dI_dm_tot = 0.4/log(10) .* I_nor;
sigma_I = abs(dI_dm_tot) .* sigma_m_tot;

I_fit = transpose(I_nor(480:540));
T_JD = transpose(T_JD(480:540));
sigma_I = transpose(sigma_I(480:540));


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

[a, V_a] = FitParabola(T_JD, I_fit, sigma_I);
a = flip(a);

sigma_a = flip(sqrt(diag(V_a)));
y_fit = a(1) .* T_JD .^2 + a(2) .* T_JD + a(3);

hold on
% makes a figure of I/I_0 as a function of T_JD with error sigma_I
errorbar(T_JD, I_fit, sigma_I,'LineStyle','none');

plot(T_JD, y_fit);
hold off
