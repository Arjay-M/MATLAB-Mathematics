%assignment 1; 3 Analyzing data

salesMen = ["Alison"; "Brandon"; "Carlos"; "Dahlia"];
month = ["January","February","March","April"];
carsSold = [11 9 10 8;
            7 11 9 12;
            8 10 5 4;
            9 13 11 4];
soldEachMonth = sum(carsSold);
salesMenTotal = sum(carsSold,2);

[sortsoldEachMonth,sortsoldEachMonthInd] = sort(soldEachMonth,'descend');
[sortsalesMenTotal,sortsalesMenTotalInd] = sort(salesMenTotal,'descend');

%print output statement

fprintf("The salesman that sold the fewest number of cars was %s, with a total of %g sold.\n",salesMen(sortsalesMenTotalInd(4)), salesMenTotal(sortsalesMenTotalInd(4)));
fprintf("The salesman that sold the most number of cars was %s, with a total of %g sold.\n",salesMen(sortsalesMenTotalInd(1)), salesMenTotal(sortsalesMenTotalInd(1)));
fprintf("The month during which the fewest number of cars was sold was  in %s, with a total of %g sold\n",month(sortsoldEachMonthInd(4)),sortsoldEachMonth(4));
fprintf("The month during which the most number of cars was sold was  in %s, with a total of %g sold\n",month(sortsoldEachMonthInd(1)),sortsoldEachMonth(1));