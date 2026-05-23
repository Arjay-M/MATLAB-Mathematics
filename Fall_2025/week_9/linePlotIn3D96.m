%plot a 3d robot arm
%create the time and position array
t = 0:0.01:0.4;
x = (0.5+5*t).*sin(2*pi/3*t).*cos(4*pi*t);
y = (0.5+5*t).*sin(2*pi/3*t).*sin(4*pi*t);
z = (0.5+5*t).*cos(2*pi/3*t);

%% Plot the 3D line graph for the robot path
plot3(x,y,z,'blue')
grid
box
zlim([0 2])
xlim([-1 0.5])
ylim([-2 0.5])
title('motion of the robotic arm')
xlabel("x")
ylabel("y")
zlabel("z")
hold on

%% slow transtion and movement of the robotic arm
%to check time array  put "t" in comand window or check workspace
%in this case the max colum is 41, size is row X colum.
for i=1:41
    plot3(x(i),y(i),z(i),'+:r')
    title('motion of the robotic arm')
xlabel("x")
ylabel("y")
zlabel("z")
pause (0.2)
hold on
end

%%plot and transtion are 2 differnt graph make sure to % on of them.
