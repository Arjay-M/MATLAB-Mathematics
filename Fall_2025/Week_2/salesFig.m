%Practice sort funtion
%Using daily sales figues of emplyes
%Create the arrays

names = ["Albert"; "Jasmine"; "Monica";]; 
days = ["Monday", "Tuesday", "Wensday", "Thursday", "Friday"];
sales = [12 23 21 25 14; 16 28 19 21 16; 15 32 24 22 19];

empTotals = sum(sales,2);
dailyTotals = sum(sales);
[sortempTotals, sortempTotalsInd] = sort(empTotals,'descend');
[sortdailyTotals, sortdailyTotalsInd] = sort(dailyTotals,'descend');

% Print output statement
fprintf ("The salesman with the highest total sales was %s\n",names(sortempTotalsInd(1)));
fprintf ("with $ %.1f in sales. \n", sortempTotals(1));
fprintf("The day of the week with the highest total sales was \n")
fprintf("%s with $%.1f in sales.\n",names(sortdailyTotalsInd(1)),day(sortdailyTotalsInd(1)));
fprintf ("The ranking of the saleman in the order of sales was: \n")
fprintf("%s\n%s\n%s\n", names(sortempTotalsInd(1)), names(sortempTotalsInd(2)), names(sortempTotalsInd(3)))
