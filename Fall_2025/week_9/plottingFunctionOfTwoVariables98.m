% Creating and Plotting a Function of Two Variables

a = input ("\nWhat is the value for a\n>");
b = input ("\nWhat is the value for b\n>");
c = input ("\nWhat is the value for c\n>");

f = @(x,y)(a*x.^2)+(b*x*y)+(c*y.^2);

%% create a functiuse subplot to create three plots (either in a column or in a row) showing a
%contour plot, a surface (mesh) plot, and a shaded surface plot.
[x,y] = meshgrid(-10:0.1:10,-10:0.1:10);
z = f(x,y);

subplot(1,3,1)
contour(x,y,z)
xlabel("x")
ylabel("y")
zlabel('z')
title("Contour plot")

subplot(1,3,2)
mesh(x,y,z)
xlabel("x")
ylabel("y")
zlabel('z')
title("Mesh plot")

subplot(1,3,3)
surf(x,y,z)
xlabel("x")
ylabel("y")
zlabel('z')
title("Surf plot")

