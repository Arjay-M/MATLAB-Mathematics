% A scrpit to calcuate the wage of Reedley College Student
numHours = input ('Please enter the number of hours you worked this week ');
payRate = input ('Please enter the number of hourly payrate($/hour)');
taxRate = input ('Please enter the tax rate (as a pecentage)');

%convert tax rate/calculations

decTaxRate = taxRate/100;
wages = numHours*payRate;
taxes = wages*decTaxRate;
netWage = wages - taxes;

% print output to screen
fprintf(['After working %f hours, your total pay was $%.f. After paying $%.1f ' ...
    'in taxes your net wages were $%.2f. \n'], numHours, wages,taxes,netWage);
 