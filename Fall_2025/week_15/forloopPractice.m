%A counter for the user in the units the user decieds




userInput = input("what number do you want to count to?\n");
choice = upper(input("What increment would you like to count by?\n A) +1\nB) +2 ","s"));

while (choice~='A'&& choice~='B'&& choice~='C'&& choice)
choice = input('That was not a vaid selection, please enter A,B,C,or D\n>>','s');
choice = upper(choice);
end
x = 0;
switch choice
    case "A"
        count = 0;
        while x < userInput
            x = x+1;
         count = count +1;
          fprintf("%.2f\n",count)
        end

    case "B"
        count = 0;
        while x < userInput
            x = x+1;
         count = count +2;
          fprintf("%.2f\n",count)
        end
    case "C"
        return
end
