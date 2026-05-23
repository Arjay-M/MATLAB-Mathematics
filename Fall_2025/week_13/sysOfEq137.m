%13.7 - Applied System of Equations

%given values
Ti = 20;
T0 = -10;
R1 = 0.036;
R2 = 4.01;
R3 = 0.408;
R4 = 0.038;
% not that rref requires Ax = b, x would be the unknowns (T1,T2, T3)
% eq 1 : -(R2+R1)*T1+R1*T2 = -R2*Ti
% eq 2 : R3*T1-(R3+R2)*T2+R2*T3 = 0  - keep in t1,t2,t3 order for A 
% eq 3 : R4*T2-(R4+R3)*T3= -R3*T0

A=[-(R2+R1) R1 0;
     R3 -(R3+R2) R2;
    0 R4 -(R4+R3)];

b = [-R2*Ti; 
      0;
     -R3*T0];

solve = rref([A b]);

T1 = solve(1,4);
T2 = solve(2,4);
T3 = solve(3,4);

q = (Ti - T1)/R1;

%print results 
fprintf("T1 = %.2f C/n \n",T1);
fprintf("T2 = %.2f C/n\n",T2);
fprintf("T3 = %.2f C/n\n",T3);
fprintf("q = %.2f W/n\n",q);