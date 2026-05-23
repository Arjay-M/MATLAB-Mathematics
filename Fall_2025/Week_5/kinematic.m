function [x] = kinematic(a,xo,vo,t)
%Kinematics - calculates the position array for constant acceleration
x = xo + vo*t+0.5*a*t.^2;


end