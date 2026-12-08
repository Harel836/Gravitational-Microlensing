x = linspace(0,20,700);      % The known x values

% The parameters a,b,c of the parabola ax^2+bx+c:
a = -0.5;
b = 10;
c = 3;

y = a * x.^2 + b * x + c;     % The "unknown" real y values

% Possible modes:
% 1: Only one sample and a comparison graph
% 2: A lot of samples and a histogram for one parameter
mode = 1;

n = 1;   % Initiate amount of samples to 1

% Relevant only for mode 2:
if mode == 2
    n = 10000;           % Set the amount of samples
    parameter = 'a';     % 'a' for a, 'b' for b, 'c' for c
end

% Arrays for the parameters of all the samples:
a_m = zeros(1,n);
b_m = zeros(1,n);
c_m = zeros(1,n);

% Runs the test n times:
for i=1:n
    % Generates random errors for the measured y values:
    y_m = y + 0.1 * y .* (2 * rand(1,width(y)) - 1);
    sigma_y_m = 0.1 * y;

    % Calls the statistical function:
    if mode == 1
        [var1,var2,var3,var4,var5,var6,var7] = getParams(x, y_m, sigma_y_m);
        a_m = var1;
        b_m = var2;
        c_m = var3;
        sigma_a_m = var4;
        sigma_b_m = var5;
        sigma_c_m = var6;
        chi = var7;

    elseif mode == 2
        [var1,var2,var3] = getParams(x, y_m, sigma_y_m);
        a_m(i) = var1;
        b_m(i) = var2;
        c_m(i) = var3;
    end
end

if mode == 1
    % Prints the values with their errors:
    fprintf('a = %g ± %g\n', a_m, sigma_a_m)
    fprintf('b = %g ± %g\n', b_m, sigma_b_m)
    fprintf('c = %g ± %g\n', c_m, sigma_c_m)
    fprintf('chi^2 = %g\n', chi)

    % Plots the graph:
    hold on

    % The measurements with their errors:
    errorbar(x, y_m, sigma_y_m, 'LineStyle','none')

    % The fitted parabola:
    y_r = a_m * x.^2 + b_m * x + c_m;
    plot(x, y_r, 'Color','b')   % Colored blue
    
    % The real parabola:
    plot(x, y, 'Color','r')     % Colored red

    xlabel('x')
    ylabel('y')
    title('The real parabola and the measurements')
    legend('Measurements', 'Fitted parabola', 'Real parabola')
    grid on

    hold off
end

if mode == 2
    if parameter == 'a'
        histogram(a_m)
        xlabel('a_m')
        title('The histogram of measured a_m values')
    elseif parameter == 'b'
        histogram(b_m)
        xlabel('b_m')
        title('The histogram of measured b_m values')
    elseif parameter == 'c'
        histogram(c_m)
        xlabel('c_m')
        title('The histogram of measured c_m values')
    end
    ylabel('Amount')
    grid on
end