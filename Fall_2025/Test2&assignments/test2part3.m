
t= 0:0.01:5;

x=2*sin(1.2*pi*t);
y= 10-1.5*t;
z= 20-0.8*t.^2;

%filter the positive values to z
keepData = z>=0;
x = x(keepData);
y= y(keepData);
z = z(keepData);

%using logic array to trim x,y,z arrays for only positive values
xMax = max(x);
yMax = max(y);

%to add color to the squaremarkers put a 'marker:color' inside the plot()
for j=1:length(x)
    plot3 (x(j),y(j),z(j),'rs')
    axis([0,1.1*xMax, 0,1.1*yMax, 0,22]); %define xyz points
    hold on
    pause(0); %creates a delay between each point

end

xlabel("x")
ylabel("y")
zlabel("z")
title("3D plotting")
grid on
box on