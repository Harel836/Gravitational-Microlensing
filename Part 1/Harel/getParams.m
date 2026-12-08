function [a,b,c,sigma_a,sigma_b,sigma_c,chi] = getParams(x, y, sigma_y)
    %{
    x: the exact known x values
    y: the measured y values
    sigma_y: the y error values
    a, b, c: the parameters of the parabola ax^2+bx+c, which we fit to
             the curve
    sigma_a, sigma_b, sigma_c: the errors of the parameters a,b,c
    %}

    n = width(y);      % Amount of measurements

    % The matrix C of the statistical method:
    C = zeros(n,3);
    for i=1:n
        for j=1:3
            C(i,j) = x(i) ^ (j-1);
        end
    end
    
    V_y = diag(sigma_y.^2);    % The variance matrix of the y measurements

    % The Statistical Method:
    
    % Calculates the vector A = (c,b,a) which contains the values
    % of c,b,a by order:
    A = inv(T(C) * inv(V_y) * C) * T(C) * inv(V_y) * T(y);
    
    % Returns the values of the parameters:
    c = A(1);
    b = A(2);
    a = A(3);

    % Calculates and returns the errors only if they are being called:
    if nargout > 3
        % Calculates the covariance matrix V_A of the values
        % of c,b,a by order:
        V_A = inv(T(C) * V_y * C);
    
        % Takes the diagonal elements of V_A, which are the variances
        % of c,b,a by order, and then takes their square roots to get their
        % errors by that order:
        sigma_A = sqrt(diag(V_A));
    
        % Returns the errors of the parameters:
        sigma_c = sigma_A(1);
        sigma_b = sigma_A(2);
        sigma_a = sigma_A(3);

        % Calculates squared chi:
        chi = sum(((y - a * x.^2 - b * x - c) ./ sigma_y).^2);
    end
end

% Defines a matrix transpose function for shortcut:
function tA = T(A)
    tA = transpose(A);
end