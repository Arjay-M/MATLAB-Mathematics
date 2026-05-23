%Analysis of 2-D array of alluminum data
%load that data into the workspace
load metalPrices.dat;
years = 2018:2021;
suppliers = ["A&J Metals";"Discount Metals";"Quality Metals";"The Metals Groups"];
suppliersAvg = mean(metalPrices,2);
yearAvg = mean(metalPrices);

%find the minimum and maximum value supplier and year along with their
%indices
[minSup,inMinSup] = min(suppliersAvg);
[maxSup,inMaxsup] = max(suppliersAvg);
[minYear,indMinYear] = min(yearAvg);
[maxYear,indMaxYear] = max(yearAvg);


%report output

fprintf("The company with the lowest average price for aluminum was %s with an average cost of $%.f per ton.\n", ...
    suppliers(inMinSup),minSup);

fprintf ("The company with the highest average price for aluminum was %s, with an average cost of $%.f per ton.\n", ...
   suppliers(inMaxsup),maxSup);

fprintf ("The year when the average price was %g, the lowest was when the average was $%g per ton.\n", ...
   years(indMinYear),minYear);

fprintf ("The year when the average price was the highest was %g, when the average was $%g per ton.\n", ...
  years(indMaxYear), maxYear );

