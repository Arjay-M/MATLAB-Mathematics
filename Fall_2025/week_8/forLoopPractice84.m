%Practice with a for loop
%Ask user for inputs

force = zeros(1,3);
distance  = zeros(1,3);
work = zeros (1,3);
for i = 1:3
    fprintf("Step %g\n",i)
    force(i) = input("What is the force applied (in N) to the object during this step.\n");
    distance(i) = input ("What is the distance (in m) that the object was moved during this step.\n");
%calculating the work    
    work(i) = force(i)*distance(i);
    totalWork = work(1)+work(2)+work(3);
    fprintf("\n");
end


%print outputs
fprintf("Step#:\t\tWork(J):\n");
fprintf("1\t\t%g\n",work(1));
fprintf ("2\t\t%g\n",work(2));
fprintf("3\t\t%g\n",work(3));
fprintf("Total: %gJ\n",totalWork);







