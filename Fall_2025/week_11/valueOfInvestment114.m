%11.4 Extra Practice for Next Week's Exam
%Value of Investment after Years of Annuity Payments

% Ask the user for the initial amount in the investment
% Ask how much money is removed (the annuity payment) from the account each year
% Ask how much interest the investment earns each year.

amount = input("What is the initial amount in the investment in $ \n>");
paymentRemoved = input ("How much money is removed from the account from each year?\n>");
intrest = input("What is the percent intrest earned per year? Enter as a whole number\n>");
intrestRate = intrest/100;
years = 0;

% Use a while loop to continue as long as the amount of money in the account is greater than zero AND
% no more than 30 years have passed


while amount>0 && years<30
    amount = amount*(intrestRate+1) - paymentRemoved;
    years = years + 1;
    if amount>0
        fprintf("The amount of the investment after year %g is $%.2f.\n",years,amount)
    end
 
end

   fprintf("The Money will run out in year %d.\n",years)

if amount>0
    fprintf ("By year %d you will have $%g amount left.\n",years,amount);
end

