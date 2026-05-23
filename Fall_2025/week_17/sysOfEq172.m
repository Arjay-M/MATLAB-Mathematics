%17.2 system of equaiton
%cmd window notes
%part A, this has unique solution
A = [2 3 -1; 4 -1 3; 7 -5 -2];
b = [5;0;-3];
sol = rref([A b]);

%part B, this has a infinite solutions
A2=[1 -1 3; 3 2 -1; 4 1 2];
b2=[4; 2; 6];
sol2 = rref([A2 b2]);

%part C, this has no solution, a b c are inconsistant in the sol3 in the eq
% a b c : d
A3=[5 2 -1; -2 -1 5; 3 1 4];
b3=[6;4;18];
sol3= rref([A3 b3]);






