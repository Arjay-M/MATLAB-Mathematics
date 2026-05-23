%17.3 solving a differental equation
%wirte a script that will determine th esolution to the following
%differential equation over the interval
%use a for loop to circle thought values of b
for b = 0.2:0.2:1.0
    [x1,y1] = ode45(@(x,y) 5*x.^b-y/6, [0 3], 10);
    plot(x1,y1)
    hold on
end
title ("Differental equation solutions")
xlabel("X")
ylabel("Y")
grid on
legend("b=0.2","b=0.4","b=0.6","b=0.8","b=1.0",'Location','northwest')