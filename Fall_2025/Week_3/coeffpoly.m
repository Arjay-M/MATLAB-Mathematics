%find the coeffiencet from the roots of the cubic equation
%Ask the user for the coefficients of the equation

cubicroots = input('Enter the three roots of a cubic eqn, in the form of [x1,x2,x3]\n');

%use the poly() to find the coefficient of the equation
coeff = poly(cubicroots);
%report output
fprintf("The cubic equation with the roots of %.g,%.g, and %.g is \n",cubicroots);
fprintf("%gx^3+%gx^2+%gx+%g\n",coeff);

