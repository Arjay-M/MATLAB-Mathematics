%1
%create an array with vales from -12 to 12 in incremetns of 0.2

%xValue = input ("Give the value for x:\n");

x= -12:0.2:12;
y1= (-0.2*x.^2)+(0.5*x)+6;
y2 = 5*(sind(6*x))+2;
%plotting funtions
plot (x,y1,"-")
hold on
plot (x,y2,"-")

title("Two funtions")
xlabel("x")
ylabel("y")
axis([-12 12 -10 10])

xValue = input ("Give the value for x:\n");
fprintf("For the value of x is %.0g, the value for y1 is %.0g and the value of y2 is %.0g\n",xValue,y1,y2);