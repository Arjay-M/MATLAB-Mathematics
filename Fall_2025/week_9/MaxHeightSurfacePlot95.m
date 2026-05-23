%surface plot for maximum height of a projectile
%set up the range of values for the variable
speed = 0:20;
angles = 0:5:180;

%use the meashgrid function to create the arrays for inital speed and angle

[v0,theta] = meshgrid(speed,angles);
maxHeight = (v0.*sind(theta).^2)/19.6;

%create a surface plot
meshc(v0,theta,maxHeight)
title('Maximum height as a function of initial speed ans angle')
xlabel("Inital Speed (m/s)")
ylabel("Inital angle (degrees)")
zlabel("Maximum height (m)")






