%plot polynomial funtion
%Ask the user to enter the inpiut of the coefficients
coef = input ("Enter a,b,c,d,e for f(x)= 4+bx^3+cx^2+dx+e in the form [a b c d e]: \n");
x = -3:0.1:3;
y = polyval(coef,x);
%plot the function
plot (x,y);
title("Polynomail funtion");
grid


