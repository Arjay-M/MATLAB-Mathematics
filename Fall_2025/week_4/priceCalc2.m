%calculating the price of an item

price = input ("Enter the orignal price of the item:\n");
tax = input ("Enter the sales tax rate, as a percentage:\n");

%call the function
finalPrice = calcPrice(price,tax);

%report output
fprintf("The inital cost of the item was $%.f. With a tax rate of %g%%. \n",price,tax);
fprintf("The overall cost will be $%.2f\n",finalPrice);