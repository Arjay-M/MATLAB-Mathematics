%solves system of equations for values of c from -10 to 10

% for loop will cylce from c=-10 to 10

for c = -10:10
    [x,y,z] = sys(c);
    plot(c,x,'x','LineWidth',2,"color",'r')
    hold on 
    plot(c,y,'o','LineWidth',2,"color",'g')
    plot(c,z,'s','LineWidth',2,"color",'b')
end

legend(['x','y','z'],'location','best')
title("Solutions to system of equations")
xlabel("c parameter")
ylabel("x,y and z")
