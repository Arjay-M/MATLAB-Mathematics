%calculating the amount of investment over several years
%User information
initial =  input ("Enter the initail amount in the account:\n");
percentage = input("Enter the percent by which the investment grows each year:\n");
numYears = input ("Enter the number of years it will take for the investment to grow:\n");
value(1) = initial;
%Create an array for the alue of investment over the 
for t=2:numYears
    value(t) = value(t-1)*(1+percentage/100);
end
%print table
fprintf("Year #\t\t Value($)\n")

for t=1:numYears
    fprintf("\t%g\t\t%.2f\n",t,value(t));
end