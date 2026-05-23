%example for for loop
%pre allocate the size of the array by filling it with zeros
array = zeros (1,5);
%use a for loop to ask for each element of the 
for i = 1:5
    array(i) = input("Enter an element for the array:\n");
end

%print out the array
fprintf("Here is your array:\n[");
fprintf("%g",array);
fprintf("]\n");