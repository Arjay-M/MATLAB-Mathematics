%Fitting to unknown Data

x =10:5:70;
y = [0.5 1.1 1.4 4.0 7.3 9.3 10.8 19.3 23.7 30.7 41.8 51.6 65.5];

%% graphing linear
subplot(3,1,1)
plot(x,y,'-r',MarkerSize=8)

p = polyfit(x,y,1);
yFitLinear = polyval(p,x);
hold on

plot(x,yFitLinear,'-b')
grid on
title("Linear function")
xlabel('x')
ylabel('y')
legend("Data","Linear fit",Location = 'northwest')
% applying goodness of fit 10B
% calculate the coeffiecient of determination (r^2)
Jl = sum((yFitLinear-y).^2);
Sl = sum ((y-mean(y)).^2);

rSquaredLinear = 1 - Jl/Sl;

%% graphing loglog
subplot(3,1,2)
loglog(x,y,'-r',MarkerSize=12)
hold on
grid on
title('LogLog Scale/plot')
xlabel('x')
ylabel('y')
legend("Data","Power Fit",Location = 'northwest')

%Find the best fit power function
p = polyfit(log10(x),log10(y),1);
m = p(1);
b = 10^p(2);
yFitPower = b*x.^m;
hold on
loglog(x,yFitPower,'-b',MarkerSize=12);

% applying goodness of fit 10B
% calculate the coeffiecient of determination (r^2)
Jp = sum((yFitPower-y).^2);
Sp = sum ((y-mean(y)).^2);

rSquaredPower = 1 - Jp/Sp;

%% graphing semiology

subplot(3,1,3)
semilogy(x,y,'-r',MarkerSize=12);
grid on
title  ('semilogy plot')
xlabel('x')
ylabel('y')
legend("Data","Exponentail fit",Location = 'northwest')

%exponential function 
power = polyfit(x,log10(y),1);
m = power(1);
b = 10^(power(2));
yFitExp = b*10.^(m*x);
hold on 
semilogy(x,yFitExp,'-b',MarkerSize=12);

% applying goodness of fit 10B
% calculate the coeffiecient of determination (r^2)
Jexp = sum((yFitExp-y).^2);
Sexp = sum ((y-mean(y)).^2);

rSquaredExp = 1 - Jexp/Sexp;

% getting best fit
rVal =[rSquaredLinear,rSquaredPower,rSquaredExp];
label = {'Linear' 'Power' 'Expoential'};
[bestFit,bestIndex] = max(rVal);

%% print output
fprintf("The function that was the best fit for the data was %s\n",label{bestIndex});
