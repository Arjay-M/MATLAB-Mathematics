%load data form the file and analyse
load heightData.dat
%create a row array for the time
time = heightData(1,:);
%create a height row array for height
height = heightData (2,:);
%get the maximum height and index
[maxHeight,index] = max(height);
fprintf("The maximum height of %g occurs at a time of %g seconds. \n ",maxHeight,time(index));
%plot height vs time
plot(time,height)
title('Height of object vs time')
xlabel('Time (seconds)')
ylabel('Height (m)')
axis([0 10 1 12])



