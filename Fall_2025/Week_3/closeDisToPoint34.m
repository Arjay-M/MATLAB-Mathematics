%calculating closest distance to a point
%define the variables x and y 

x=-10:0.1:30;
y=2*x-10;
dist = sqrt((x-5).^2+(y+10).^2);
[minDist,index] = min(dist);

%report output
fprintf(['The ship is closest to the lighthouse when it is at the point (%g,%g) ' ...
    'when it is %.2gkm away. \n'], x(index),y(index),minDist);