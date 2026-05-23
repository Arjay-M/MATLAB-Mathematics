%find the roots from coefficeients of a quadratic
%Ask the user for the coefficients of the equation

coeff = input(['Please enter the values of a,b&c from ax^2+bx+c=0 in the' ...
    ' form [a b c]\n']);

%use the roots() to find the roots of the ploynomial
quadroots = roots(coeff);
%report the roots of the polynomial 
fprintf ('The roots of %gx^2+%gx+%g=0 are\n', coeff);
fprintf('%.3g\n %.3g\n',quadroots);
fprintf("%.3g+%.3gi\n %.3g+%.3gi\n",real(quadroots(1)),imag(quadroots(1)), real(quadroots(2)),imag(2))
