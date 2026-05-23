% Script that calculates the thermal expansion of a steel cube in the first
% second and third dimensions, given the intial side length and change in
% temperature


Length = input('enter the side length of the metal cube in cm:\n');
Temp = input('enter the change in temperature of the steel cube in Celsius:\n');


LinExpansion = (1.2*10.^-5)*Length*Temp;

AreaExpansion = ((2*1.2)*10.^-5)*(Length^2)*Temp;

VolExpansion = ((3*1.2)*10.^-5)*(Length^3)*Temp;

fprintf("Given an initial side length of %.3f cm, and a change of %.3f Celsius," + ...
    " the steel cube will expand by %.3f cm on each edge, %.3f cm^2 on each face," + ...
    " and %.3f cm^3 volumetrically.\n\n",Length,Temp,LinExpansion,AreaExpansion,VolExpansion);
