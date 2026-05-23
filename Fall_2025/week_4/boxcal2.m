%calculating the details of the box
%ask the user define inputs
length = input('enter the length of the box:\n');
width = input('enter the width of the box:\n');
height = input('enter the height of the box:\n');

%call functions
[volume, surfaceArea] = boxcalc(length,width,height);
fprintf ("For the length %g, width %g and height %g the box will have a Volume of %g " + ...
    "and the surface area is %g. \n ", length,width,height,volume,surfaceArea);