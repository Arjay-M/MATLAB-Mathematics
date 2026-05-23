% Simple Blackjack Game vs Computer
while true

userRoll1 = randi(10);
userRoll2 = randi(10);
userHand = userRoll1 + userRoll2;
comRoll = randi(10);
comRoll2 = randi(10);
comHand = comRoll + comRoll2;

fprintf("Your hand is %g. The computer has a %g.\n",userHand,comRoll)
choice = input('Hit or Stand? Enter h or s:\n', 's');
if choice == 'h'
    userHand = userHand + randi(10);
    if userHand > 21
    
        fprintf("You busted!")
        return
    end
end
while comHand < 17
    comHand = comHand + randi(10);
end
fprintf("You have a hand of %g.\n",userHand)
fprintf("The dealer has a hand of %g.\n",comHand)
if comHand > 21 || userHand > comHand
    fprintf("You win!\n\n")
    
elseif userHand < comHand
    fprintf("Dealer wins.\n\n")
    
else
    fprintf("It's a tie.\n\n")
    
end
end