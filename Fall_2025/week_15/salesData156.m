%this is part 2 of 15.6 - sales Data

% write the main program to calculate the revenue for the items 
%define the user inputs

numItems = input("enter the number of items:\n>");

%use a for loop to ask for the information and create each of the
%salesItems class
for i=1:numItems
    name = input("Enter the names of the objeect:\n>","s");
    prices = input("Enter the price of the item:\n>");
    numbersold = input("Enter the Number of those items sold:\n");
    item(i) = salesItem(name,prices,numbersold); %the names inside the brackets must match the for loop
end

totalRev = 0;
for i=1:numItems
    item(i).display
    totalRev = totalRev+item(i).revenue;
end

fprintf("Total Revenue:\t%.2f\n",totalRev)