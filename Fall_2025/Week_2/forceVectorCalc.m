%calcualting a force vector 
%calcualting the distance bewteen two points
%ask user for two sets of coordinates(A&B)
cord1 = input ('Enter the three cordinates of the first point, in m, as an array in this form [x y z]\n');
cord2 = input ('Enter the three cordinates of the first point, in m, as an array in this form [x y z]\n');
force = input('Enter the magnitude of the force acting between point A and B, in N. \n');

%calculate the vector
vector = cord2 - cord1;
length = norm(vector);
unit = vector/length;
forceVector = unit*force;
%report output of the forcevector
fprintf("The force vector is %g,%g,%g in N. \n",forceVector);
