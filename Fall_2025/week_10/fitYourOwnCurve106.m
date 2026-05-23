%Find your own fit curve

r2 = 0;

while r2<=0.9

x = [0 1 2 3 4 5];
y = [8 8 10 15 15 20];

%ask the user to guess the m and b
m = input ("Guess what the m is in the equation y=mx+b\n>");
b = input ("Guess what the b is in the equation y=mx+b\n>");
p = [m b];
yFit = polyval(p,x);
J = sum((yFit-y).^2);
S = sum ((y-mean(y)).^2);
r2 = 1-J/S;
hold off
plot(x,y,'+:b',MarkerSize=12)
hold on
plot(x,yFit)
fprintf("Your coefficient of determinaton was %.3g.\n",r2);
end
fprintf("Congratuations! your function f(x) %.3gx+%.3g was succssessful.\n", p);

%CTRL + C to terminate loop