%produvtion cost for a company
%create an arrays for the the tables

prodVol = [120 50 20 30; 
           140 70 15 40; 
           130 60 25 20; 
           100 80 20 30];
prodCost = [8 9 1;
           6 3 3;
           9 5 2;
           5 4 4];

%Mutliply martrices

quarterCat = prodVol*prodCost;
categoryCost = sum(quarterCat);


%report the cost for each category
fprintf ("Total cost in labor: \t$%.1f \n" , categoryCost(1));
fprintf ('Total cost in labor: \t$%.1f \n' ,  categoryCost(2));
fprintf ('Total cost in material: \t$%.1f \n',  categoryCost(3));

quaterCost = sum(quarterCat,2);

%report the cost for each quarter
fprintf ("First quater cost: \t$%.f \n", quaterCost(1) );
fprintf ('Second Quater cost: \t$%.f \n', quaterCost(2));
fprintf ('Third quater cost: \t$%.f\n', quaterCost(3));
fprintf ('Fourth qurater cost: \t$%.f \n', quaterCost(4));