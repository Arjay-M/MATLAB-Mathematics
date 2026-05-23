%Fitting fitting the linear function to data
%list all the elements of the array for x and y

y = [2.8 2.5 3.0 4.7 4.4 5.5 5.4 5.7 7.0 8.0 7.3 8.8]; % no clear differnece so label all values
%x = [0.25 0.5 0.75 1 1.25 1.5 1.75 2 2.25 2.5 2.75 3]; differnce is 0.25

x= 0.25:0.25:3;

%% plot data points
plot(x,y,'s:r')
grid on
title("Fitting a linear funtion to  data")

%% determine the linear funtion that best fit the 
p = polyfit(x,y,1);

%this is for the x values, polyval evaluates a polynomail at specific points,
%it creates a new y for the best fit line
yFit = polyval(p,x); 
hold on
plot(x,yFit);
legend("Data","Linear fit",Location = 'northwest')

%% applying goodness of fit 10B
% calculate the coeffiecient of determination (r^2)
J = sum((yFit-y).^2);
S = sum ((y-mean(y)).^2);

rSquared = 1 - J/S;
%adjust output statement
fprintf("The linear function that best fit this data if fx = %gx+%g.\n",p);
fprintf("The coefficient of determination is %.3g. \n", rSquared );

