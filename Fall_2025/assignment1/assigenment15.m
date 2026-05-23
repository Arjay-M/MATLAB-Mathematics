%assigenment 1 : 5, 4(a)

x=-10:0.1:30;
y = 2*x-10;

%distance eq sqtr((x2-x1).^2+(y2-y1).^2)

distance = sqrt((x-5).^2+(y+10).^2);
[minDistance,disIndex] = min(distance);

fprintf('The ship is closest to the lighhouse when it is at the point(%g,%g) when it is %.2gkm away. \n', x(disIndex),y(disIndex),min(distance));

