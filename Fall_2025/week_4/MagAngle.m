function [mag,angle] = MagAngle(x,y)
%MagAngle converts rectangular cordinates to polar
mag = sqrt(x^2+y^2);
angle = atan(y/x);

end