%16.2 interpoaltion example
% write a script that uses pchip interpolation to determine the following.
% pchip(x,y, input), x - independent variable, y - dependent variable,
% input - the x values where you want to evaluate the function

time = [0 1 3 4 7 10 12 13 14];
distance = [0 62 170 182 360 580 675 700 750];

%The estimated time traveled (in miles rounded to one decimal place after
%2.0,6.0 and 10.5 hours

timeTraveled = [2.0 6.0 10.5];
hour = pchip(time,distance,timeTraveled);

fprintf("The distance traveled for 2.0 hours is %.1f miles\n",hour(1))
fprintf("The distance traveled for 6.0 hours is %.1f miles\n",hour(2))
fprintf("The distance traveled for 10.5 hours is %.1f miles\n",hour(3))

% The estimated amount of time (in hours, rounded to two decimal places) it
% tool to travel after 100,400, and 629 miles.

distanceTraveled = [100 400 629];
miles = pchip(distance,time,distanceTraveled);

fprintf("The amount of time it took to drive 100 miles is %.2f hours.\n",miles(1))
fprintf("The amount of time it took to drive 400 miles is %.2f hours.\n",miles(2))
fprintf("The amount of time it took to drive 629 miles is %.2f hours.\n",miles(3))

plot(distanceTraveled,hour)



