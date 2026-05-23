%GPA Calculator

%need to get each grade, muliply each grade by the corresponding points,
%make points = numbers

%ask user for the anmount of courses and make an array for units, and
%grades.
courses = input("How many courses have you taken this year?\n>");

unit = zeros(1,courses);
grades = strings(1,courses);
points = zeros(1,courses);

%Repeating for loop to ask for valid letter grades and units for each
%letter.
for i = 1:courses
    grades(i) = upper(input("Enter the letter grade you recived A, B, C, D or F:\n>","s"));  
    grades(i) = string(grades(i));


    while grades(i) ~= "A" && grades(i) ~= "B" && grades(i) ~= "C" && grades(i) ~= "D" && grades(i) ~= "F"
    grades(i) = upper(input('That was not a vaid selection, please enter A,B,C,D or F\n>',"s"));
    grades(i) = string(grades(i));
    end

       switch grades(i)
             case "A"
                  points(i) = 4;
             case "B"
                  points(i) = 3;
             case "C"
                  points(i) = 2;
             case "D"
                  points(i) = 1;
             case "F"
                  points(i) = 0; 
       end


    unit(i)= input("What are the number of units :\n> ");
end

%Calculating outputs
score = unit .* points;
totalScore= sum(score);
totalunits = sum(unit);

%report outputs
 if totalunits == 0
     fprintf("Your total GPA is 0.00")
 else
     finalGpaCalc = totalScore / totalunits;
 end

 fprintf("Your Total GPA is %.2f\n",finalGpaCalc)



