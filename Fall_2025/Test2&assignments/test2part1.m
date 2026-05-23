%test 2 problem 1 filtering arrays wotj logical arrays

age = [25 11 16 19 17 18];
name = ["John","Julia", "Andrew" ,"Sydney", "Kyle" ,"Michelle"];
gender = ["M" ,"F" ,"M" ,"F", "M", "F"];

limit = age>=18&age<=25;
qualiage = sum(limit);

female =  age==11|age==19|age==18;
qualiName = name(female);


over18 = age>=18;
overAge = name(over18);


fprintf("The people are atleast 18 years or older are %s %s %s\n>", overAge(1),overAge(2),overAge(3));
fprintf("The Women are %s %s %s\n>",qualiName(1),qualiName(2),qualiName(3));

