% test 3 part 2 - differental equation
%given values 
R = 100;
C = 0.05;
%Vin = 2*e^(-2*t)*V;
V0 = 0;

[t,V] = ode45(@(t,V) 2*exp(-2*t)*1-V/(R*C), [0 10], V0);
n = length(V);
fprintf("The voltage after 1 second is %.3fV\n",V(n))

[t,V] = ode45(@(t,V) 2*exp(-2*t)*2-V/(R*C), [0 10], V0);
n = length(V);
fprintf("The voltage after 2 second is %.3fV\n",V(n))

[t,V] = ode45(@(t,V) 2*exp(-2*t)*4-V/(R*C), [0 10], V0);
n = length(V);
fprintf("The voltage after 4 second is %.3fV\n",V(n))

plot(t,V)
xlabel("Time(s)")
ylabel("Voltage(V)")
title("Voltage Across Capacitor")
grid on 