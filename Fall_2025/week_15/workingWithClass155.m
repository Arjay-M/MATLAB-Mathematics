%This is part 2 of creating and working with classes 15.5
%create a main program for two box instances
length = input("Enter the length of the first box, in meters.\n>");
width = input("Enter the width of the first box, in meters.\n>");
height = input("Enter the height of the first box, in meters.\n>");

box1  = box(length,width,height);

length = input("Enter the length of the second box, in meters.\n>");
width = input("Enter the width of the second box, in meters.\n>");
height = input("Enter the height of the second box, in meters.\n>");

box2  = box(length,width,height);
fprintf("Box #1")
box1.display

fprintf("\nbox #2\n")
box2.display

%compare the volume of box 1 and box 2
if box1.volume>box2.volume
    fprintf("\nBox #1  has a larger volume than Box #2\n")
elseif box1.volume<box2.volume
    fprintf("\nBox #2  has a larger volume than Box #1\n")
else
    fprintf("Both boxes have the same volume\n")
end
