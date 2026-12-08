a = load("phot.dat");

t = a(:,1);
m = a(:,2);
sigma_m = a(:,3);

m0 = 20.479;
sigma_m0 = 0.008;

delta_m = m - m0;
sigma_delta_m = sigma_m + sigma_m0;

I = 10 .^ (-0.4 .* delta_m);
sigma_I = abs(-(0.4/log(10)) .* I .* sigma_delta_m);

%errorbar(t,delta_m,sigma_delta_m,'LineStyle','none')
%errorbar(t,I,sigma_I,'LineStyle','none')
