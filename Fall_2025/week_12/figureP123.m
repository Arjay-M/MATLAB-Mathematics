%solves fluids problem

% values
% Enter the three pipe resistances(R1-R3) as an array.
% [10000 14000 14000]
% Enter the three pressures(pa,pb, and pc) as an array.
% [4320 3600 2880]

%solutions 
% Flow Rate of q1: 0.0625ft^3/sec
% Flow Rate of q2: 0.00606ft^3/sec
% Flow Rate of q3: 0.0588ft^3/sec
% Pressure p1 = 3685 lb/ft^2


%ask user for values of resistance and pressure
R = input ("Enter the three pipe resistances(R1-R3) as an array.\n");
p = input ("Enter the three pressures(pa,pb, and pc) as an array.\n");

%set up system of equations
A = [ R(1) 0    0     1; 
      0    R(2) 0    -1;
      0    0    R(3) -1;
      1    -1   -1    0];
b = [ p(1); 
     -p(2);
     -p(3);
      0];

sol =  rref([A b]);
q(1)= sol(1,5);
q(2)= sol(2,5);
q(3)= sol(3,5);
p1=   sol(4,5);

%report results 
for i=1:3
    fprintf("Flow Rate of q%g: %.3gft^3/sec\n", i,q(i))
end
fprintf("Pressure p1 = %.0f lb/ft^2\n",p1)

