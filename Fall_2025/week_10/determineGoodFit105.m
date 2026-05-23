%calculating the goodnes of fit for four functions
x = [1 3 4 4.5 7];
y(1,:) =[3 5 6 4 6];
y(2,:) =[2 3 2 5 6];
y(3,:) =[1 3 7 8 10];
y(4,:) =[8 7 6.5 5 2];

%note: y(1,:) means that the function below will look through the whole
%array, the 1 becomes i and in a (x,y,1) y = y(i,:), inorder to represent
%all of the elements in the 4 arrays above
%% find linear fit function for y1
for i=1:4
p = polyfit(x,y(i,:),1);
yFit = polyval(p,x);
J = sum((yFit-y(i,:)).^2);
S = sum ((y(i,:)-mean(y(i,:))).^2);
rSquared = 1 - J/S;
plot(x,y(i,:),'+');
hold on
plot(x,yFit);
end
%report coefficient of determination
if(rSquared>=0.9)
    fprintf("The linear funtion f(x) = %.2g+%.2g is a good fit for y%g with a" + ...
        " coeffiecient of determination of %g.\n",p,i,rSquared);
else 
    fprintf("There is no good lineat fir for y1.\n");
end
%% find linear fit function for y2




