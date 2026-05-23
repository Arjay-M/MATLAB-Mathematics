%convets a range of harrenhiet values to celcius
minTemp = input("Enter the minimum farenhiet temperature value:\n");
maxTemp = input("Enter the max farenhiet temperature value:\n");
tempF = linspace(minTemp,maxTemp,6);
tempC = FarhToCeis(tempF);
%fprintf('\nFahr:\t%6.2fF\n',tempF)
%fprintf('\nCels:\t%6.2fF\n',tempC)
%fprintf("\n\n\n")
tableTemps = [tempF;tempC];
fprintf('Fahr:%6.2f\260F = Cles:%6.2f\260C\n',tableTemps)
