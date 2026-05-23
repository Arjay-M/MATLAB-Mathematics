%Dice game

userMoney = 100;
fprintf ("Your balence is $100\n");
choice = "Y";
while choice == "Y"

%number generator
User = randi(6);
Computer =randi(6);
%cases
if  User>Computer
        fprintf("You\t%g>%g\tComputer\n",User,Computer)
        moneyTotal = userMoney.*2;
        fprintf("Congrats you Won! your roll was greater than the computer. You new balence is %g",moneyTotal);
else
        fprintf("You\t%g<=%g\tComputer\n",User,Computer)
        moneyTotal = userMoney/2;
        fprintf("You lose! Your roll was less or equal to the computers. Your new balence is $%g",moneyTotal);
end


%ask if the user wants to keep playing
fprintf("\nWould you like to keep playing?\n");
fprintf("Y: Yes\n");
fprintf("N: Quit\n");

choice = upper(input('','s'));
while (choice~='Y'&& choice~='N')
choice = upper(input('That was not a vaid selection, please enter Y,N\n>>','s'));
end
end

fprintf("Your Total earnings is $%g\n",moneyTotal);
