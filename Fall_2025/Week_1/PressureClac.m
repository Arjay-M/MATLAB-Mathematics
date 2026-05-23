% A script to calculate pressure in PSI or Pa
% convert lbs and inches to newton and meters
forceN = forceLbs*4.4482;
lengthMet = lengthIn*0.0254;
widthMet = widthIn*0.0254;

%Calculate the pressure In PSI or Pa
pressurePSI = forceLbs / (lengthIn*widthIn);
pressurePa = forceN / (lengthMet*widthMet);

% Print the output of the script to screen
fprintf("Pressure: %.3f psi or %.0f Pa. \n", pressurePSI, pressurePa);