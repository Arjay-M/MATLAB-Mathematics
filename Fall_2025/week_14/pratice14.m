%% comparing solver result with analttical solution
%ode45 solve differential equations
% y-x*y is the funtion definition: dy/dx  = y-x*y
%[0 5] is the interval
% 10 is the initla constant : y(0) = 10

[x,y]  = ode45(@(x,y) y-x*y, [0 5], 10);
%plot the solution
plot(x,y,'o')

%% Solve the equation using method of speration of variables 
ysol = 10*exp(-0.5*x.^2+x);
hold on 
plot(x,ysol,'-')


