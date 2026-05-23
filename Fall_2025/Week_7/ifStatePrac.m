%scrpit to understand if else statement

numbers =  input("Enter a series of numbers that add up to 10 as an array in the form [...]\n");
sumNumbers = sum(numbers);
% Check if the sum of the numbers equals to 10
if (sumNumbers==10)
fprintf("The numbers you choose added up to 10!");
else 
fprintf("The numbers you choose did not add up to 10. They add to %g\n",sumNumbers);
end




