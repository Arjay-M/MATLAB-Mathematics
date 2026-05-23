%% command window notes for week 8
randi(10) %in the command window calls random intergers up to 10
% you can signify upper and lower case letters with
choice = "y"
upper(choice)

%% 8.5 menu script with loops
choice = input('','s');
while (choice~='A'&& choice~='B'&& choice~='C'&& choice~='D'&& choice)
choice = input('That was not a vaid selection, please enter A,B,C,or D','s');
choice = upper(choice);
end
% this code creates 4 choices "A,B,C,D"
