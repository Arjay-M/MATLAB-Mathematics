%adding vectors
    %aks the user for the magnitude and angle for each vector
mag1 = input('Enter the magntuide of the first vector: \n');
angle1 = input('Enter the angle, CCW from the x-axis in degrees for the first first vector:\n');

mag2 = input('Enter the magntuide of the second vector: \n');
angle2 = input('Enter the angle, CCW from the x-axis in degrees for the first second vector:\n');

%call components funtion
[x1,y1] = Componets(mag1,angle1);
[x2,y2] = Componets(mag2,angle2);

%add like componets together
xTotal = x1+x2;
yTotal = y1+y2;

%call magnitude funtion
[magTotal, angleTotal] = MagAngle(xTotal,yTotal);

%report angle
fprintf ('The recultant vector has a magnitude of %.3g and the angle of %.3g degrees.\n',magTotal,angleTotal);
