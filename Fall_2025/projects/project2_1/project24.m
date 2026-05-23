% 2.4 - application to other classes
%write a script that asks the user to choose one of 3 physics problems to
%solve 

fprintf("What would you like to solve for?\n");
fprintf("A: Max Height from Projectile motion\n");
fprintf("B: Final velocity\n");
fprintf("C: Total Resistance in a parallel circuit\n");
fprintf("D: Exit the Program\n>>");
choice = upper(input("",'s'));


while (choice~='A'&& choice~='B'&& choice~='C'&& choice~='D'&& choice)
choice = input('That was not a vaid selection, please enter A,B,C,or D\n>>','s');
choice = upper(choice);
end

% make a switch case for the each choice
switch choice
     case "A"
        fprintf("Note that the equation for max height is \nHmax = (v0)^2*(sind(theta)^2)/(2*gravity)\n")
        v0 = input("What is the inital velocity of the object in m/s?\n>");
        theta = input("What is the angle in degrees?\n>");
        gravity = 9.8;
        Hmax = (v0)^2*(sind(theta)^2)/(2*gravity);

        fprintf ("The Max height is %.2fm\n",Hmax)
        
     case "B"
          fprintf("Note that the equation for Final Velocity is \nvf=sqrt(v0*cos(theta)^2+(v0*sin(theta))^2)\n")
           v0 = input("What is the inital velocity of the object in m/s?\n>");
           theta = input("What is the angle in degrees?\n>");
           vf=sqrt(v0*cosd(theta)^2+(v0*sind(theta))^2);

           fprintf("The Final Velocity is %.2fm/s\n",vf)


     case "C"
          fprintf("Note the equation for Total Resistance in a parallel circuit is rT = (r1*r2*...)/(r1+r1+...)\n")
          r = input("How many resistors are there?\n>");
        if r == 0
            fprintf("The total resistance for the %1g resistors is 0 ohms.\n",r);
            return
        else
            %initalzing multiplicaiton and addition
            multi = 1;
            sum = 0;    

          for i = 1:r
              fprintf("What is the value for r%d\n", i)
              value(i) = input(">");
              multi = multi * value(i); 
              sum = sum + value(i);

          end
              rTotal = multi/sum;
              fprintf("The total resistance for the %1g resistors is %.2f ohms\n",r,rTotal)
        end

     case "D"
         return

end