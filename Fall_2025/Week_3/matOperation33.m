%Two by two matrix operation

a = input ('Enter a 2x2 array in the form, [a b; c d] \n ');
b = input ('Enter a 2x2 array in the form, [a b; c d] \n ');

sum = a + b;
%print the result
fprintf ("The result of A+B is: \n%g\t%g\t\n%g\t%g \n",sum(1,1),sum(1,2),sum(2,1),sum(2,2));
 
arraymult = a.*b;

%print the result
fprintf ("The result of A.*B is: \n%g\t%g\t\n%g\t%g \n",arraymult(1,1),arraymult(1,2),arraymult(2,1),arraymult(2,2));

matmulti = a*b;
%print the result
fprintf ("The result of A*B is: \n%g\t%g\t\n%g\t%g \n",matmulti(1,1),matmulti(1,2),matmulti(2,1),matmulti(2,2));
