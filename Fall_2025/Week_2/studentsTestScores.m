%Create the arrays to display student names and test scores

names = ["Alex"; "Bridget"; "Carlos"; "Devan"];

testScores = [98 62 87 82;
              89 85 86 90; 
              87 65 72 81;
              75 82 86 93];

%Plotting graphs in 2D array
testNumbers = 1:4;
plot(testNumbers,testScores', '-o');
xlabel("Test number");
ylabel("Test scores");

title("Test scores")
ylim([50 100]);
sector = names;
legend(sector, 'Location','northeast');

totalAvgScore = mean(testScores,2);

[numRows,numCols] = size(testScores);

%sort for the highest value, attached to students
[sortedMaxAvgScore, sortedMaxAvgScoreInd] = sort(totalAvgScore,'descend');
sortedStudents = names(sortedMaxAvgScoreInd);


% Print output statement for student with max value
fprintf ("The student with the highest test score was %s, With the score of %.2f \n", ...
    names(sortedMaxAvgScoreInd(1)),sortedMaxAvgScore(1));
