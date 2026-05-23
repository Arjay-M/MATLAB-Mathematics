%change in temperature application 14.4
%define the constants
% can you make a this animated?
k= 0.1;
T_0 = 20;
hold on
for Ti =  0:10:100
[t,T]  = ode45(@(t,T) k*(T_0-T), [0 50], Ti);
plot(t,T)
end
grid on 
title("Temperature vs Time for different intital Tempratures")
xlabel("Time(s)")
ylabel("Temperature(C)")




