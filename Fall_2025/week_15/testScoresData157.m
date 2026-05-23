%test score data 15.7

%A main program script should ask the user how many students they would like to enter. 

numStudents = input("How many students are there?\n>");

% Use a for loop to ask for the information and create the objects of the student class.

for i = 1:numStudents
    name = input("What is the name of the student?\n>",'s');
    test1=input("Enter the score form test 1\n>");
    test2=input("Enter the score form test 2\n>");
    test3=input("Enter the score form test 3\n>");
    score(i) = student(name,test1,test2,test3);
end

scoreAvg = 0;
for i=1:numStudents
    score(i).display
    scoreAvg = scoreAvg + score(i).testAverage;
end
classAvg = scoreAvg/numStudents;
fprintf("The average for the whole class was %.2g\n",classAvg)



