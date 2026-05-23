%assignemnt 2.1
%test 2 part 2

% a script that will keep track of the population of a certain species in a habitat

r = input("Enter the population growth rate, as a decimal less than one.\n>");
K = input("Enter the maximum population that the habitat will support\n>");
N = input("Enter the inital size of the population.\n>");
    
incPopulation= r*N*((K-N)/K);
yearCount = 0;

popCap95 = K*0.95;


fprintf("Year: %d\t\tPopulation: %f\n", yearCount,N);

while (N<popCap95)
      incPopulation= r*N*((K-N)/K);
      N = N + incPopulation; 
    yearCount = yearCount+1;

fprintf("Year: %d\t\tPopulation: %.0f\n", yearCount,N);

end

fprintf("The population will reach 95%% of capacity during year %d.\n",yearCount);

