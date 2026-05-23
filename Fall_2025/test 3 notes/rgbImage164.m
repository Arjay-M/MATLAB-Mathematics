%16.4 -RGB image
%load the Mcdonalads imange
photo = imread("mcdonalds.png");
%display image
subplot(2,2,1)
imshow("mcdonalds.png")
%define the RGB layers 
red = photo(:,:,1);
green = photo(:,:,2);
blue = photo(:,:,3);
%modify the red color to blue
detectingRed = red > 200 & green<100 & blue<100;

red(detectingRed) = 0;
green(detectingRed) = 0;
blue(detectingRed) = 255;

newphoto(:,:,1) = red;
newphoto(:,:,2) = green;
newphoto(:,:,3) = blue;

%display the new logo
subplot(2,2,2)
imshow(newphoto)

%modify the yellow color to white
detectingYellow = red>200 & green>150 & blue<50;

%goes form yellow to white
red(detectingYellow) = 255;
green(detectingYellow) = 255;
blue(detectingYellow) = 255;

newphoto(:,:,1) = red;
newphoto(:,:,2) = green;
newphoto(:,:,3) = blue;

%display the new logo
subplot(2,2,3)
imshow(newphoto)





