%Menu script with loops
%% printed situations
fprintf("Select the operation that you would like to paractice:\n");
fprintf("A: Multiplication\n");
fprintf("B: Addition\n");
fprintf("C: Subtraction\n");
fprintf("D: Exit the Program\n>>");
choice = input('','s');
while (choice~='A'&& choice~='B'&& choice~='C'&& choice~='D'&& choice)
choice = input('That was not a vaid selection, please enter A,B,C,or D\n>>','s');
choice = upper(choice);
end
%%generates random numbers 1 to 10
num1= randi(10);
num2= randi(10);
%% gives cases for A,B,C,D
switch choice
    case "A"
        fprintf("%g*%g\n",num1,num2)
        answer = num1*num2;
    case "B"
        fprintf("%g+%g\n",num1,num2)
        answer = num1+num2;
    case "C"
        fprintf("%g-%g\n",num1,num2)
        answer = num1-num2;
    case "D"
        return
end
%% comparing the users guess with the calculated input
 guess = input ("input your answer:\n");
while (guess~= answer)
    guess = input("Sorry that was incorrect. Please enter a new guess:\n");
end
fprintf("You are correct the answer is %g.\n",answer);