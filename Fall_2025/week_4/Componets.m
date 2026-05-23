function [x,y] = Componets(mag,angle)
%funtions that convert between rectangular and polar coordinates
% componets - convertspolar cordinates to rectangular
x = mag*cosd(angle);
y= mag*sind(angle);
end