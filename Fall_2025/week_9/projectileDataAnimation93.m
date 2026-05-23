% 9.3 Plotting the Trajectory of a Projectile; Filtering Data; Animation
%ask for the details of the project
initHeight = input('Enter the inital height of the projectile in m:\n');
initvelocity = input('Enter the inital velocity of the projectile in m/s:\n');
initangle= input('Enter the inital angle of the projectile with the horizontal in degrees:\n');

g = 9.8;

% Set up a time array
t = 0:0.1:30; %time here is in seconds

%calculate the arrays for the x and y position of the projectile
x = initvelocity*cosd(initangle)*t;
y = initHeight + initvelocity*sind(initangle)*t-1/2*g*t.^2;

%filter values of y arrays that negative
keepData = y>=0;
x = x(keepData);
y= y(keepData);

%plot the graph of the trajectory using x and y arrays
xMax = max(x);
yMax = max(y);
%to add color to the squaremarkers put a 'marker:color' inside the plot()
for j=1:length(x)
    plot (x(j),y(j),'square')
    axis([0,1.1*xMax,0,1.1*yMax]);
    hold on
    pause(0); %creates a delay between each point

end

xlabel("distance (m)");
ylabel("height (m)");

%report output statements
fprintf("The heightest point reached was %.2fm. \n",yMax);
fprintf("The projectile traveled %.2fm horizontally before hitting the ground. \n",xMax);


