%plotting using kinematics funtion

a = input("Enter the value of accerleration in m/s^2:\n");
xo = input("Enter the value of the inital position in m:\n");
vo = input("Enter the value of the inital velocity in m/s:\n");
tf = input("Enter the length of time in s: \n");
t = 0:0.1:tf;
x = kinematic(a,xo,vo,t);

plot(t,x);
grid
title("Kinematics Graph")
xlabel("Time(s)")
ylabel("Position(m)");

xf = max(x)+2;
axis = ([0,tf,0,xf]);


