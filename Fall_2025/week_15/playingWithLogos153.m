% playing with logos 15.3

logos = imread("logos.jpg");
%save the threee layers of the array to threee different 
red = logos(:,:,1);
green = logos(:,:,2);
blue = logos(:,:,3);

%use subplot to show logos
subplot(2,2,1)
imshow("logos.jpg")

%% modify the black colors
black = red<50 & green<50 & blue<50;
red(black) = 255;
green(black) = 0;
blue(black) = 0;
newlogo(:,:,1) = red;
newlogo(:,:,2) = green;
newlogo(:,:,3) = blue;

%display the new logo
subplot(2,2,2)
imshow(newlogo)

%% modify the image such that white pixels are changed to a light yellow
white = red>240 & green>240 & blue>240; % the numbers are on the scale of rgb from 0-255
red(white) = 255;
green(white) = 255;
blue(white) = 204;

newlogo(:,:,1) = red;
newlogo(:,:,2) = green;
newlogo(:,:,3) = blue;

%display the new logo
subplot(2,2,3)
imshow(newlogo)

%% modify convert the blue in the twitter and windows logos to white
white = red<200 & green>50 & blue>150; % the numbers are on the scale of rgb from 0-255
red(white) = 255;
green(white) = 255;
blue(white) = 255;

newlogo(:,:,1) = red;
newlogo(:,:,2) = green;
newlogo(:,:,3) = blue;

%display the new logo
subplot(2,2,4)
imshow(newlogo)