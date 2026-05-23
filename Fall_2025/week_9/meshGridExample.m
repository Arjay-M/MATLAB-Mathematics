a = -3:3;
b = -4: 4;
[x,y] = meshgrid(a,b);
z = x.^2-y.^2;
mesh(x,y,z)
% can also do meshz(x,y,z),moves model among z axix
% meshc(x,y,z),combines a model and a contour graph below it
% contour(x,y,z), creates a graph instead of a model
% waterfall(x,y,z), cuts model









