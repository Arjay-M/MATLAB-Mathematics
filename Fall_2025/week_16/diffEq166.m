%16.6 - differental equation

y0=0;

%eq for differental: dy/dx = 2-(9/5+t)(y)
[t,y] = ode45(@(t,y) 2-(9/5+t)*y, [0 10],y0);


[ymax, IndMax] = max(y);
time = t(IndMax);

fprintf("The time that it takes to get to near 2g/L is %.1f seconds\n",time)

plot(t,y)
xlabel("time(s)")
ylabel("Concentration(g/l)")
title("Salt Concentration vs Time")
grid on



