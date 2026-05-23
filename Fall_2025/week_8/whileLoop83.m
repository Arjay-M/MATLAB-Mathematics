%determine the number of yeear ti will rtkae an investment to reach $1000
inital = input("Enter the inital amount of the investment.\n");
perc = input ("Enter the percentage by which the account increases.\n");
%set the inital value
value = inital;
count = 0;
%while loop
while (value <1000)
    value = value*(1+perc/100);
    count =count+1;
end
fprintf("The investment would be worth $1000 after %g years.\n",count);

