%notes for wk6

qualityname = names(qualify);
qulifyVotes = votes(qualify);
%the "names(qualify)" states a filter for qualify, "names" is the title of
%the preset that we want to filter.

"%s" is for names, %f Specifies the number of digits after the decimal point.
                   %g controls the total number of significant digits, not the number of decimal places.

%operatiors: ~,&,| ; not, and, or ; inverts value, muliplication and ouputs
%1 if both inputs are 1, addition and will output 1 if either inputs are 1

%using logical operators to report whos between 20 and 29
over20under29 = (age>=20)&(age<=29);
between20and29 = sum(over20under29);