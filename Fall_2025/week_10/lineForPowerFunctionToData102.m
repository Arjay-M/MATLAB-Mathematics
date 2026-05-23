%fitting a power function to data
clf %this does clc at the position of the script


y = [0.1 1.1 3.4 2.5 6.0 5.3 11.6 14.1 19.5 22.4 29.8 37.1];
x= 0.25:0.25:3;

%plot points on  a linear scale
subplot(2,1,1)
plot(x,y,'xk',MarkerSize=12);
grid on 
title ("Linear scale/plot")

%plot points on a loglog scale
subplot(2,1,2)
loglog(x,y,'xb',MarkerSize=12)
grid on
title('LogLog Scale/plot')

%Find the best fit power function
p = polyfit(log10(x),log10(y),1);
m = p(1);
b = 10^p(2);
yFit = b*x.^m;
fprintf('The best fit power function y = %.2f*x^%.2f.\n',m,b)

%add the fit function to the exsisting graph
subplot(2,1,1)
hold on 
plot(x,yFit)
legend("Data","Power Function Fit", Location="northwest")
subplot(2,1,2)
hold on 
loglog(x,yFit)
legend("Data","Power Function Fit", Location="northwest")


