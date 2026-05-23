% a script to plot the graph for an example of projectile motion
%define the inputs

h0 = input ('Please enter the inital height (in m): ');
v0 = input ('Please enter the inital speed(in m/s): ');
theta = input('Please enter the inital angle (in degrees)');

% create an array for time t
t = 0:0.1:3;
h = -4.9*t.^2+(v0*sind(theta))*t+h0;

%plot for the height of the projectile over time

plot(t,h);
title('Projectile motion')
xlabel('Time(s)')
ylabel('Height(m)')
grid
axis([0 3 0 25])