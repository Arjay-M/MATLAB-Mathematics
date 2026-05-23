
load census
%create 
plot(cdate,pop,'o')
grid on
title('US population from 1770 to 1990')
xlabel('Year')
ylabel('POpulation in million')
hold on
t = 1770:1990;
popCub = spline (cdate,pop,t);
plot(t,popCub)
legend("Census Data","interpolation",Location ="northwest")
%Find population using inperolation (liner, cubic spline, pchip)
lin1945 = interp1(cdate,pop,1945);
cub1945 = spline(cdate,pop,1945);
pchip1945 = pchip(cdate,pop,1945);

%create three output statements
fprintf("A linear interpolation calculates a population of %.1f million in 1945.\n", lin1945)
fprintf("A cubic spline calculates a population of %.1f million in 1945.\n", cub1945)
fprintf("A pchip calculates a population of %.1f million in 1945.\n", pchip1945)

%% can be shown 2 ways
%1
%use your cubic spline interpolation to approximate the year
at100Mill = popCub>99 & popCub<101;
pop100Mill = popCub(at100Mill);
year100Mill = t(at100Mill);

%2
%idx = find(popCub>99 & popCub<101,1,"first");
%year100Mill = t(idx);




