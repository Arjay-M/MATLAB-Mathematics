%assignemt 1 : 4 finding minimum function

x = 0:0.1:10;
y = functionEq(x);
%get min 
xmin = fminbnd(@functionEq,0,10);
ymin = functionEq(xmin);

plot(x,y,'-')
title("Minimum of a Function")
xlabel("x")
ylabel("y")

hold on 
plot(xmin,ymin,'x',MarkerSize=12)
fprintf("The minimum of the function occurs at the point (%.2f,%.2f).\n",xmin,ymin);


