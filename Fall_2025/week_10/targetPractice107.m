%Target practice

%asking useer for initial velocity and initial angle
distance = 0;
attempts = 0;
while distance<48 || distance>52

   v0 = input('What is the initial veoclity in (m/s^2) that the ball was thrown?\n>');
   angle = input("What is the initial angle, in degrees, that the ball was thrown?\n>");

   distance = (v0^2*sind(2*angle))/9.8; %sind, d is degrees, without it calcualtion would be in rad


if distance <48 || distance>52
   fprintf("Your ball was not in the target range of 48-52 meters. It went %g meters. Try again.\n", distance)
   attempts = attempts+1;
  %% you can stop the counter at a certain point,optional
   % if attempts==10
   %  fprintf("You have attempted 10 trys")
   %  break;
   % end
else
     fprintf("Your ball went %.2g meters\n",distance);
 fprintf ("Congratulations! You hit the target! It took you %g attempts to hit the target!\n",attempts)

end
end



