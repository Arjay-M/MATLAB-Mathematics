%variable cost

%inform user of cost breakdown
fprintf("The standard price of a widget is $3.\nIf you were to purchase 100 or more widgets" + ...
    " the price per widget drops to $2.60,\nand if you purchase 500 or more widgets, it drops to $2.30.\n");
widgets = input("\nHow many widget would you like to buy?\n>");

while widgets<=0
widgets = input("Enter a new value, Value must be greater than 0.\n");
end

    if (widgets>=500)
   widCost = 2.30;
    elseif (widgets>=100)
   widCost = 2.60;   
    elseif (widgets<100)
   widCost= 3;     

    end
%calculate total Widget cost
totalCost = widgets.*widCost;        

%print output
fprintf("The total cost for %g widgets will be $%g, " + ...
    "which is $%g per widget.\n",widgets,totalCost,widCost);



