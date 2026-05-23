%production ans payroll calculation
%list the arrays of each of the variables


worker = [1 2 3 4 5];
hourlyWage = [10 12.5 11.50 16 15];
hoursWorked = [40 43 37 35 45];
numWidgets = [1000 1100 900 1300 1250];

%calculate of various cariaclecs
workersPay = hourlyWage.*hoursWorked;
totalPay = sum(workersPay);
totalWidgets = sum(numWidgets);
avgWidgetCost = totalPay/totalWidgets;
avgWidgetPerHour = totalWidgets./sum(hoursWorked);
widPerHour = numWidgets./hoursWorked;
[maxWidgetPerHour,index] = max(widPerHour);

%print result
fprintf ('Total workers pay:\t$%.3g\n',workersPay);
fprintf ('Total # of Widgets made:\t%.f\n',totalWidgets);
fprintf ('Average Labor Cost Per Widget:\t$%.3g\n',avgWidgetCost);
fprintf ('Average number of Widgets Produced per man-hour:\t%.3g\n',avgWidgetPerHour);

fprintf ("The worker that produced the highest number of widgets per hour was worker #%g " + ...
    "with and average of %.3g widgets made per hour. \n",index ,maxWidgetPerHour);


