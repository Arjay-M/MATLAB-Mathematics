%Plotting polynomials
roots = [-9 -4 1 4 9];

%create a vector ranging from -10 to 10
x = -10:0.1:10;
polynorm = poly(roots); 
%y values that matches x values 
y = polyval(polynorm,x);
%Plot the polynomail curve
plot(x,y);
hold on 
%up to this point^ the blue graph is created and kept unchanged by the hold
%on funtion

%plot of (-9,0),(-4,0),...,(9,0)
rootsy = [0 0 0 0 0];
plot(roots,rootsy,'+');
title('Fifth order equation graph')
ylabel('y')
xlabel('x')



