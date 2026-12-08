x = linspace(0,20,70);      % The known x values

% The parameters a,b,c of the parabola ax^2+bx+c:
a = -0.5;
b = 10;
c = 3;

y = a * x.^2 + b*x + c;     % The "unknown" real y values

% Possible modes:
% 1: Only one sample and a comparison graph
% 2: A lot of samples and a histogram for one parameter
mode = 1;

n = 1;   % Initiate amount of samples to 1

% Relevant only for mode 2:
if mode == 2
    n = 10000;           % Set the amount of samples
    parameter = '1';     % '1' for a, '2' for b, '3' for c
    
end

% Arrays for the parameters of all the samples:
a_m = zeros(1,n);
b_m = zeros(1,n);
c_m = zeros(1,n);


for num=1:n
    y_m = y + 0.1 * y .* (2*rand(1,n) - 1);
    sigma_y_m = 0.1 * y;
    untitled2;
    a_m(num) = var1;
    b_m(num) = var2;
    c_m(num) = var3;
end

histogram(a_m)

hold on
errorbar(x,y_m,sigma_y_m,'LineStyle','none')
y_r = a_m * x.^2 + b_m*x + c_m;
plot(x,y_r)
hold off