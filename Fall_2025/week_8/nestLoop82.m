%8.2create a 2D array with nested loop
names = ["Alicia";"Benard";"Carlos"];
days = ["Monday";"Twesday";"Wensday";"Thusday";"Friday"];
%create a nested loop
for n=1:3
    for d=1:5
        fprintf ("Please enter the sales amount for %s on %s.\n",names(n),days(d));
        sales(n,d) = input ("");
    end
end

%calculate the total slaes for each employee
empTotal = sum(sales,2);
dailyTotal = sum(sales);
%construct two tables
fprintf ("Name:\t\tSales($)\n")
for n=1:3
    fprintf("%s\t\t%.2f\n",names(n),empTotal(n));
end
fprintf("Days\t\tDaily Sales($)\n");
for d=1:5
    fprintf("%s\t\t%.2f\n",days(d),dailyTotal(d));
end