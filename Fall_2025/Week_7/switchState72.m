%7.2using switch statement for a menu
%calculating the mass of a rod
diam = input("Please Enter the diamter of the rod in cm. \n");
length = input("Please enter the length of the rod in cm.\n");
radius = diam/2;
volume = pi*radius/2*length;
fprintf("Please enter the number of metal you will like to choose:\n");
choice = input("A. steel\nB. Copper\nC. Aluminium\nD. Titainum","s");

%use switch statement to set the density and metal name 
switch(choice)
    case {'A','a'}
        density = 7.87;
        metal = 'steel';
    case {"B",'b'}
        density = 8.93;
        metal = 'copper';
    case {'C','c'}
        density = 2.70;
        metal = 'aluminium';
    case {"D",'d'}
        density = 4.51;
        metal = 'Titainium';
    otherwise
        fprintf("You did not enter a valid choice.");
end
mass = density*volume;
masskg = mass/1000;
fprintf("Your %s rod will have a mass of %.2f or %.2fkg\n",metal,mass,masskg);


