%Calculating distance bwteen two points
%Ask the user for two sets of cordinantes

cord1= input ('Enter the three cordinates of the first point, in m, as an array in this form [x y z].\n');
cord2= input ('Enter the three cordinates of the first point, in m, as an array in this form [x y z].\n');

 %calculate the vector
 vector = cord2 - cord1;

 %calculate the distance between the two points
 distance = norm(vector);

 %print the output statement
 fprintf ('The vector connecting the first coordinate to the second coordinate is %g,%g,%g m\n', vector);
 fprintf ("The distance between the points is %.2g \n",distance);
