% assignment 2
%test 2 part 5

% Set up a program that keeps track of transactions for a bank account.

balence = input("Enter the total amount of money in the bank account:\n>$");

while (balence<=0)
    balence = input("That was not a valid entry.\n Enter the total amount of money in the bank account:\n>$");
end

choice = " ";
while choice ~='3'
fprintf("What would you like to do?\n")
fprintf("1. Desposit\n");
fprintf("2. Withdraw\n");
fprintf("3. Quit Program\n");

choice = input("Please select from the options above.\n>",'s');

while (choice ~='1' && choice ~='2'&& choice ~='3'&&choice)
    fprintf("That wasn't a valid input.\n")
    choice = input("Please select from the options above.\n",'s');
end

switch choice
    case "1"
        addition = input("What is the amount you would like to deposit. \n>$");
         balence = balence + addition;
    case "2" 
        subtract = input("What is the amout you would like to Withdraw. \n>$");
        while subtract > balence
           fprintf("The account that you are widthdrawing from has $%2.f.\n The amount you are widthdrawing is more than the account.\n",balence);
           subtract = input("What is the amout you would like to Withdraw. \n>$");
        end

          balence = balence - subtract;
    case "3"
        fprintf("Ending Program...\n");
          fprintf("Balence $%.2f\n",balence);
    return 
end

fprintf("New Balence $%.2f\n\n",balence);
end
