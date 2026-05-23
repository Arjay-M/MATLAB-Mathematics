function [timeB] = timetobouy(x)
%Time to buy:Calculating the time to get to the bouy
d = sqrt(((100-x)^2)+(50)^2);
timeB = x/1.5+ d/0.5;

end
