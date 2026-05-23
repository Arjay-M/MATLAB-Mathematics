%Fit data to an exponential function
%list the arrays of each of the variavles
x = 0.25:0.25:3;
y =[15 23 43 63 63 109 120 138 188 203 271 436];
%plot both linear and semilogy graph for the data 
subplot(2,1,1)
plot(x,y,'sr')
grid on
title ("Linear plot")
subplot(2,1,2)
semilogy(x,y,'+r');
grid on
title  ('semilogy plot')
%exponential function
power = polyfit(x,log10(y),1);
m = power(1);
b = 10^(power(2));
yFit = b*10.^(m*x);

%plot the fitted exponential funtion
subplot(2,1,1)
hold on 
plot(x,yFit);
legend("Data","Exponential fit",Location = "northwest")

subplot(2,1,2)
hold on 
semilogy(x,yFit);
legend("Data","Exponential fit",Location = "northwest")

fprintf('The exponential function that best fit the data is f(x) = %.2f*10^(%.2fx)\n',b,m)
