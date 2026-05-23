%dividing the polynomials
%ask the user the inputs of the coefficients of the polynomials

quad = input('Enter the values of a,b,c for ax^2+bx+c=0, in the form of [a b c] \n');
bin = input('Enter the values of d,e for dx+c=0, in the form of [d e] \n');

%divide the quadratic equation by the binomail equation
[quo,rem] = deconv(quad,bin);
fprintf("The quotient is %gx+%g and the remainder is %g \n", quo,rem(3));



