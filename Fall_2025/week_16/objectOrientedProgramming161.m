%list the user define varables
temp = input("Enter the temperature used, in each test, in celcuis as an array:");
press = input("Enter the pressure used in each test, in atm, as an array:");
mass = input("Enter the mass produced during each test, in gram, as an array:");
volume = input("Enter the volume produced during the test, in cm^3 as an array:");

% use a for loop to circle through each of the test
for i=1:2
    proc(i) = process(temp(i),press(i),mass(i),volume(i));
end

% report the output statements
fprintf("\n Process #1, Using a temperature of %g\260C and a pressure of %g atm, produced a density of %.2f g/cm^3",proc(1).temperature,proc(1).pressure,proc(1).density);

if proc(1).difference<proc(2).difference
    fprintf(" which was closer to the goal of 2.00g/cm^3 than\n")

elseif proc(2).difference<proc(1).difference
    fprintf("which was farther from the goal of 2g/cm^3")

else 
    fprintf("Which is close to the goal 2 g/cm^3")
end
    fprintf("Process #2, using a temperature og %g\260C and a pressure of %g atm, produced a density of %.2f g/cm^3" ...
        ,proc(2).temperature,proc(2).pressure,proc(2).density);

