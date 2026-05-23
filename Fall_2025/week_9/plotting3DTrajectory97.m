%Plotting a threee dimenional trajectory of a projectile

v_0x= input("What is the inital velociy of the projectile in the x direction in m/s?\n>");
v_0y= input("What is the inital velociy of the projectile in the y direction in m/s?\n>");
v_0z= input("What is the inital velociy of the projectile in the z direction in m/s?\n>");
%time array
t=0:0.01:30;
g = 9.8;

%claculating the x,y,z corrdinates
x = v_0x*t;
y = v_0y*t;
z = v_0z*t-0.5*g*t.^2;

%filter the positive values to z
keepData = z>=0;
x = x(keepData);
y= y(keepData);
z = z(keepData);

%using logic array ti trim x,y,z arrays for only positive values
xMax = max(x);
yMax = max(y);
zMax = max(z);

%to add color to the squaremarkers put a 'marker:color' inside the plot()
for j=1:length(x)
    plot3 (x(j),y(j),z(j),'rs')
    axis([0,1.1*xMax, 0,1.1*yMax, 0,1.1*zMax]); %define xyz points
    hold on
    pause(0); %creates a delay between each point

end

xlabel("x")
ylabel("y")
zlabel("z")
title("3D graph of the trajectory")
grid on
box on

horizontalDistance = sqrt(xMax^2+yMax^2);
fprintf("The highest point reaches during this trajectory was %gm.\n",yMax);
fprintf("The projectile traveled %.2gm horizontally before hitting the ground.\n",horizontalDistance);
