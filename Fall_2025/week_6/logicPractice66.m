%practicing logical operators
%array for names and ages
name = ["Jose", "Arron", "Lucy", "Andrea", "Thomas", "Michael", "Sara"];
age = [23 15 34 18 28 29 19];

%using logical operators to report whos in their and under 20
over20under29 = (age>=20)&(age<=29);
between20and29 = sum(over20under29);

under20 = age<20;

%Filter for the names 
underAge = name(under20);


fprintf("The number of people in their 20's is %d\n",between20and29);
fprintf("The names of the people under 20 is %s, %s, %s\t\n",underAge(1),underAge(2),underAge(3));





