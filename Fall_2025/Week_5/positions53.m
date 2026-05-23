%read the data from positions.dat
load positions.dat
%creating a colum array for x and y for positions.dat
x = positions(:,1);
y = positions(:,2);

%plotting the poistions of x&y
plot (x,y,'Color','r')
title ('positions')
xlabel ('x-axis')
ylabel ('y-axis')
axis ([0 16 0 16])

%creating a distance array for each point on the graph given: (10,12)
plot (10,12, "x",'Color','k')
xi = 10;
yi = 12;
%equation for distance
distanceCalc = sqrt((x - xi).^2 + (y - yi).^2);

fprintf("The distance from each point to (10,12) is:\n");
fprintf("%.2f\t",distanceCalc);

%Getting the minimum distance for the points to the object
[minDist,indexMin] = min(distanceCalc);
xMin = x(indexMin);
yMin = y(indexMin);


fprintf('\nThe minimum distance to the object %.2f is and the coordinates are (%.2f,%.2f)\n',min(distanceCalc),xMin,yMin);
plot (xMin,yMin,'x','Color','m')