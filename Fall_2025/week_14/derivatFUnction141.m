
time = 0:10;
pos = [0,1,2,4,7,11,14,16,17,18,18];
n = length(time);
der = (pos(3:n)-pos(1:2-2))./(t(3:n)-t(1:n-2));

plot(t,pos)
grid on 
title("Position function")
n = length (t);
%der = (pos(3:n)-pos(1:2-2))./(t(3:n)-t(1:n-2));
subplot(2,1,2)
plot(t(2:n-1),der)
grid on 
xlim ([0 10])
title ("Velocity function")

%report max and average velocity
maxVel = max(der);
avgMel = mean(der);
avgVel = (pos(n)-pos(1))/(t(n(t));