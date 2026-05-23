%week 5 notes
ID = pigWeights(:,1);
%This line extracts all rows from the first column of the matrix or table pigWeights and stores them in the variable ID.
%If you were to switch 1 with 2 then it would read the second colum

%for ploting
%plot height vs time
plot(time,height)
title('Height of object vs time')
xlabel('Time (seconds)')
ylabel('Height (m)')
axis([0 10 1 10]) %this is, axis([xmin xmax ymin ymax])


%eq for caculating distance between point on graph and a point that is
%given: (10,12)
plot (10,12, "x")
xi = 10;
yi = 12;

distanceCalc = sqrt((x - xi).^2 + (y - yi).^2);

%when to use the prefix load and read
load heightData.dat
pigWeights = xlsread('PigWeights.xlsx');
%The difference is in the file they are kept in, .dat and .xlsx.
%The dat is a script so it is alreasy read-able on matlab
%The .xlsx is a excel spread sheet that needs a name for itself inorder for
%it to be read
colors
'm' = magenta
'r' = red
'k' = black

%f - fixed decimal format
%g - controls sig fig digits
%-