% mock coding test for 1-3

%% maxheightCalc
v0 = input("Provide the initial speed for v0 in m/s: ");
g = 9.8;
maxHt= ((v0).^2)/(2*g);

fprintf("The max height is %.1f\n\n",maxHt);

%% pressure calc
fprintf("Pressure Calculator\n");
forceLbs = input("Enter the amount of force in lbs: \n");
lengthIn =  input("Enter the length in inches: \n");
widthIn = input("Enter the width in inches: \n");

forceN = (forceLbs * 4.4482);
lengthMeters = (lengthIn * 0.0254);
widthMeters = (widthIn * 0.0254);
pressurePsi = forceLbs / (lengthIn * widthIn);
pressurePa = forceN / (lengthMeters * widthMeters);

fprintf("The pressure is %.3fpsi and the pressure in pascal is %.0fpa\n\n",pressurePsi,pressurePa);

%% 