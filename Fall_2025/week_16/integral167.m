%16.7 - integral
%given values
c = 10^-3;
v0=0;
%use ode45 to solve the diff eq
[t,V] = ode45(@(t,V) 0.002*(1+sin(0.2*t))/c, [0 1], v0);
n = length(V);
fprintf("The voltage after 1 second is %.2fV\n",V(n))

[t,V] = ode45(@(t,V) 0.002*(1+sin(0.2*t))/c, [0 2], v0);
n = length(V);
fprintf("The voltage after 2 seconds is %.2fV\n",V(n))

[t,V] = ode45(@(t,V) 0.002*(1+sin(0.2*t))/c, [0 5], v0);
n = length(V);
fprintf("The voltage after 5 seconds is %.2fV\n",V(n))

[t,V] = ode45(@(t,V) 0.002*(1+sin(0.2*t))/c, [0 10], v0);
n = length(V);
fprintf("The voltage after 10 seconds is %.2fV\n",V(n))
