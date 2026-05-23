%analyzing 2d array 3(a)
load metalsPrices.dat;
years = 2018:2021;
suppliers = ["Discount Metals";"A%J Metals";"The Metals Group";"Quaility Metals"];
suppliersAvg = mean(metalsPrices,2);
yearAvg = mean(metalsPrices);

%find the minimum and maximum value supplier and year
[minSup,inMinSup] = min(suppliersAvg);
[maxYear,indMaxYear] = max(yearAvg);

fprintf("The company with the lowest average price for aluminum was %s with an average cost of $%.f per ton.\n", ...
    suppliers(inMinSup),minSup);
fprintf ("The year when the average price was the highest was %g, when the average was $%g per ton.\n", ...
  years(indMaxYear), maxYear );