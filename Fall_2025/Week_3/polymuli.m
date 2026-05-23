%mulitplying polynomials
%ask the user for the coefficients of the two binomials

bin1 = input ("Enter the values of a b in the form [a b]: \n");
bin2 = input ("Enter the values of c d in the form [c d]: \n");

%muliply the two bionomials
prod = conv(bin1,bin2);
fprintf("The product of %gx+%g and %gx+%g is %gx^2+%gx+%g\n",bin1, bin2, prod);
