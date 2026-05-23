%16.3 system of equations
%Write a script that will:
% • Ask the user for the angles 𝜃_1 and 𝜃_2, in degrees
% • Solve the system of equations shown above

theta1 = input("Enter theta 1 in degrees.\n>");
theta2 = input("Enter theta 2 in degrees.\n>");

A = [-sind(theta1) sind(theta2);
      cos(theta1) cos(theta2)];
b = [0;
    40];

%comes from AF = b, need to get F_AB and F_AC both are unknown
F =  A\b;
F_AB = F(1);
F_AC = F(2);

% • Report the tension in cables AB and AC, rounded to two decimal places.
% • If either cable has a tension greater than 35 lbs, state that the cable will break

fprintf("The tention in cable AB is %.2f N.\n",F_AB)
fprintf("The tention in cable AC is %.2f N.\n",F_AC)

if F_AC>35
    fprintf("The cable is going to break.\n")
elseif F_AB >35 
        fprintf("The cable is going to break.\n")
end



