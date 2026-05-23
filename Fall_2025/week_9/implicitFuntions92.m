%Ellipses and hyperbolas as implicit funtion
%ask for user define inputs
a = input("Enter the value of a:\n");
b = input("Enter the value of b:\n");

%create the first out of the two plots (ellispe)
subplot(1,2,1)
fimplicit(@(x,y) (x.^2/a^2+y.^2/b^2-1))
grid
axis([-10 10 -10 10])
axis square

%create the second plot of the graph(hyperbola)
subplot(1,2,2)
fimplicit(@(x,y) (x.^2/a^2-y.^2/b^2-1))
grid
axis([-10 10 -10 10])
axis square


