function [costTank,hTank] = cylinder47(r)
%Funtion that will calculate the hieght of the cylinder
%Raidus is given

v=600;
hTank = v/(pi*r.^2);
costTank = 400*(2*pi*r*hTank)+600*(2*pi*r.^2);
end