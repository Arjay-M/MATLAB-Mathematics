% test 3 part 2 - RBG image part b
pic = imread("mcdonalds.png");
subplot(3,1,1)
imshow("mcdonalds.png")

%define the RGB layers 
red = pic(:,:,1);
green = pic(:,:,2);
blue = pic(:,:,3);

%modify the red color to blue
detectingRed = red > 200 & green<100 & blue<100;
red(detectingRed) = 0;
green(detectingRed) = 0;
blue(detectingRed) = 255;

newpicblue(:,:,1) = red;
newpicblue(:,:,2) = green;
newpicblue(:,:,3) = blue;
subplot(3,1,2)
imshow(newpicblue)

%modify the yellow color to white
detectingYellow = red>200 & green>150 & blue<50;

red(detectingYellow) = 255;
green(detectingYellow) = 255;
blue(detectingYellow) = 255;

newpicwhite(:,:,1) = red;
newpicwhite(:,:,2) = green;
newpicwhite(:,:,3) = blue;
subplot(3,1,3)
imshow(newpicwhite)