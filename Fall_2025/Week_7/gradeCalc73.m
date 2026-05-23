%7.3grade calulator
%request for the user input
test = input ("What the score for the test:\n");
hW = input ("What score for the homework average:\n");
final = input ("What is the score in the final exam:\n");

%calucates the overall score
ovaScore = 0.6*test+0.2*hW+0.2*final;

%use if else conditonal statement to assign grade
if (ovaScore>=90)
    grade = "A";
elseif (ovaScore >=80)
    grade = "B";
elseif (ovaScore >=70)
    grade = "C";
elseif (ovaScore >=60)
    grade = "D";
end

if (ovaScore <0)
   fprintf("The values are incorrect try again.\n");
       grade = "F-";
elseif (ovaScore <60)
    grade = "F";
end

fprintf("Your final grade is %s.\n",grade);





   