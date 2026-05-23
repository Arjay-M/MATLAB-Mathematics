% A script to calculate the max height
%define the inputs

v0 = input ('Please enter the inital speed in m/s:');

%create an array for maxHt
maxHt = (v0^2)/19.6;

%print result
fprintf (['For the inital speed of %g m/s, the maximum height reaches by the \n'  ...
    'ball will be %g m. \n'], v0, maxHt);