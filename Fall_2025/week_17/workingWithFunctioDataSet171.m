% 17.1 - working with a function data set
%create the array for time and velocity

time = 0:1:8;
velocity = [0 5 12 20 28 35 40 42 43];

%an estimate with a cubic spline interpolaration, of the velocity after
%3.5(round to one decimal place)
velocity35 = spline(time,velocity,3.5);
fprintf("The velocity after 3.5s was approximately %.1f m/s.\n",velocity35)

% an estimate of the distance traveled over this time by integrating the
% velocity over time.
distance35 = trapz(time,velocity);
fprintf("The object traveled a distance of approximately %.1f m.\n",distance35)

%create an array for the acceleration of the object by finding the
%derivatie of the function over is time period (use the centeral difference
%method)

n=length(time);
acc = (velocity(3:n)-velocity(1:n-2))./(time(3:n)-time(1:n-2));
subplot(2,1,1)
plot(time,velocity)
title("Velocity against time graph")
xlabel("Time(s)")
ylabel("Velocity(m/s)")

subplot(2,1,2)
plot(time(2:n-1),acc)
xlim([0 8])
title("acceleration against time graph")
xlabel("Time(s)")
ylabel("Acceleration(m/s^2)")