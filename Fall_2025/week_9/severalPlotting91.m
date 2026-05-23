%plotting an explicit function using fplot
a = 0.1:0.1:1;
hold on
for a = 0.1:0.1:1
f = @(x) x.*exp(-a*x);
fplot(f,[0 10])
end
grid
title("f(x)= xe^(-ax) for diffferent values of x")





