% Import data from xlsx file
data = readmatrix("ElectRates.xlsx");

% Create collumn array for zipcodes and rates
zipCodes = data(:,1);
rates = data(:,2);

% Find minimum and maximum electricity rates
[minRate,minIndex] = min(rates);
[maxRate,maxIndex] = max(rates);

% Calculate average rate for all zipcodes
avgRate = mean(rates);

% Print results
fprintf("The zipcode with the highest electricity rate is %g with a rate of $%.4g per kW-hr.\n",zipCodes(maxIndex),maxRate);
fprintf("The zipcode with the lowest electricity rate is %g with a rate of $%.4g per kW-hr.\n",zipCodes(minIndex),minRate);
fprintf("The average electricity rate for all zipcodes is $%.4g per kW-hr.\n",avgRate);