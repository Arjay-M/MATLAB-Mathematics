%2(b)
h0 = input ('Please enter the inital height (in m): \n');
v0 = input ('Please enter the inital speed(in m/s): \n');
theta = input('Please enter the inital angle (in degrees):\n');

% create an array for time t
t = 0:0.1:5;
h = -4.9*t.^2 + (v0*cosd(theta))*t + h0;

%plot
plot(t,h);
title('Projectile motion')
xlabel('Time(s)')
ylabel('Height(m)')
grid
axis([0 5 0 25])
