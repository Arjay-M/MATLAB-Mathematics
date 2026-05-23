%acceleration and velocityt 13.4
%deriviing velocity from acceleration
%this uses integration

acc = @(t) 7*t.*sin(5*t);
count = 1;
for t = 0:0.02:10
    vel(count) = integral(acc,0,t);
    count = count + 1;
end
t = 0:0.02:10;
plot(t,vel);
title("Plot of velocity against time")
xlabel("Time(s)")
ylabel("Velocity(m/s^2")