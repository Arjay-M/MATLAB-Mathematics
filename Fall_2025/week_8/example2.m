%example of a While loop

%set inital value of total to zero
total = 0;

%ask for values to add together
%once the sum is greater than 100, it will stop adding
while total <=100
    number = input("Enter a number:\n");
    total = total +number;
    fprintf ("Current Sum: %g\n",total)
end

fprintf("\nThe final value of your sum is %g.\n",total)