%velocity ands position 13.2 

%integrate velocity function to find the position of object
%create the function handle
vel = @(t) 5+7*t.^2; %t is an array so instead of ^2 we put .^2

%integrate vel to find the distance traveled
dis_traveled= integral(vel,2,10);
position = 5 + dis_traveled;

%report final position
fprintf("At 10s, the object will have be at the position of %.1f \n",position)






