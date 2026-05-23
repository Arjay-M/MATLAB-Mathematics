%test 3 part 1 - Numerical integration and differentation

%i = 2.0+e(-0.2*t)*cosd(t);
y0=0;
%direvative
[t,V] = ode45(@(t,V) 3*(2.0+exp(-0.2*t)*3.*cosd(t)), [0 10],y0);
n = length(V);

subplot(2,1,1)
plot(t,V)
xlabel("Time(S)")
ylabel("volatage(V)")
title("Volltage passing though a conductor")
grid on 
fprintf("The total voltage at for t=0 to t=10 is %.2f V\n",V(n))
hold on 
%integral
x = 0:1:10;
y = @(x) 2.0+exp(-0.2*x)*3.*cosd(x);
ingetralfunc = integral(y,0,10);
n = length(ingetralfunc);
fprintf("The total charge is %.2fC\n",ingetralfunc(n))
subplot(2,1,2)

plot(x,y(n))
xlabel("Time(S)")
ylabel("Charge(C)")
title("Charge passing though a inductor")
grid on 
