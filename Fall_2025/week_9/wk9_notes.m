%week 9 notes

%% command window, example of implicit funtion
f = @(x) (x.^2+3*x)
fplot(f,[-2 4])
%function that is called goes here where f is
%[-2 4] is the array we want

%example of implicit funtion
f = @(x) (x.*sin(x))
f(3)

%note that f changes the graph

%% gives ellispe
 fimplicit(@(x,y) (x.^2+y.^2-9))

 %setting axis
 xlim([0 5])
 ylim([-3 3])
 axis ([0 5 -4 4])

%setting both axes to have the same scale
axis square

%% making subplots, muliple graphs
subplot(m, n, p)
%m = number of rows
%n = number of columns
%p = the position (or index) of the current subplot, counted left to right, top to bottom
subplot(2,2,1)

plot(x,y1)
subplot(2,2,2)
plot(x,y2)
subplot(2,2,3)
plot(x,y3)
subplot(2,2,4)
plot(x,y4)
%note that the z in the corrdinates moves the graph to a different position
1 = top left
2 = top right
3 = bottom left
4 = botton right

%Plots squares and a dotted line, all in red
plot(x,y,'s:r') 

%Adds a left arrow and text, starting at the point (0,0)
text(0,0,'\leftarrow sin(0)=0') 

%% logarithmic scales

%Creates plot with a logarithmic scale on the y-axis
semilogy(x,y) 


% Creates plot with a logarithmic scale on the y-axis
semilogx(x,y)

%% Mesh grid example - 98 

[x,y] = meshgrid(-10:0.1:10,-10:0.1:10);
subplot(1,3,2)
mesh(x,y,z)
xlabel("x")
ylabel("y")
zlabel('z')
title("Mesh plot")

%% 
fcontour(f)     %creates a contour plot
fimplicit(f)    %Plots an implicit 3D function
fmesh(f)        %creates 3d surface
fplot3(fx,fy,fz) %creates 3d line plot
fsurf(f)        %creates a shaded 3d surfae plot