function [volume, surfaceArea] = boxcalc(length,width,height)
%function to calculate vilue and surface area
volume = length*width*height;
surfaceArea = 2*length*width+2*length*height+2*width*height;
end