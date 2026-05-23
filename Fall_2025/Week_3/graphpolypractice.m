%plot polynomial funtion
%Ask the user to enter three coefficients
cubicroots = input('Enter the three roots of a cubic eqn, in the form of [x1,x2,x3]\n');

%finding the coefficients of the cubic equation
coeff = poly(cubicroots);

fprintf('The cubic equation with roots %.g, %.g, and %.g is:\n', cubicroots);
fprintf('%gx^3 + %gx^2 + %gx + %g = 0\n', coeff);

%create a range
range = input('Enter the min and max x values for plotting in the form [xmin xmax]: ');
x = range(1):0.1:range(2);
y = polyval(coeff,x);

%plot the function
plot(x,y);
hold on;
plot(cubicroots, [0 0 0], '-x');
title("cubic polynomail funtion");
grid