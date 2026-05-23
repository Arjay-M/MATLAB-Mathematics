function [x,y,z] = sys(c)
%sys - solves system of equations based on parameter 

A = [1 -5 -2; 6 3 1; 7 3 -5];
b = [11*c; 13*c; 10*c];

sol = rref([A b]);
x = sol(1,4);
y = sol(2,4);
z = sol(3,4);



end