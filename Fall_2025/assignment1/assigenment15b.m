%assigenment 1 : 5, 4(b)

a = input ('Enter a 2x2 array in the form, [a b; c d] for matirx A \n>');
b = input ('Enter a 2x2 array in the form, [a b; c d] for matirx B\n>');
c = input ('Enter a 2x2 array in the form, [a b; c d] for matirx C\n>');
d = input ('Enter a 2x2 array in the form, [a b; c d] for matirx D\n>');


add=a+b;
addMulti = (a+b)*c;
multi=c*d;
subMultiAdd=(a-c)*(c+d);

fprintf("The result for a+b is: \n%g\t%g\t\n%g\t%g \n",add(1,1),add(1,2),add(2,1),add(2,2));

fprintf("The result for (a+b)*c is: \n%g\t%g\t\n%g\t%g \n",addMulti(1,1),addMulti(1,2),addMulti(2,1),addMulti(2,2));

fprintf("The result for c*d is: \n%g\t%g\t\n%g\t%g \n",multi(1,1),multi(1,2),multi(2,1),multi(2,2));

fprintf("The result for (a-c)*(c+d) is:  \n%g\t%g\t\n%g\t%g \n",subMultiAdd(1,1),subMultiAdd(1,2),subMultiAdd(2,1),subMultiAdd(2,2));


