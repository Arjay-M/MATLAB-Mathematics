%15.4 creating a colorful pattern
% write a script that will create an RGB image that is 200X300 pixels

%image size 
% note img1 = (row range(pixel size), colum range(pixelsize), color(rgb) channel)
img1 = zeros(200,300,3);

 %red
img1(1:100, 1:100, 1) = 225;
img1(1:100, 1:100, 2) = 0;
img1(1:100, 1:100, 3) = 0;

%terquoise
img1(1:100, 101:200, 1) = 64; 
img1(1:100, 101:200, 2) = 208;
img1(1:100, 101:200, 3) = 225;

 %blue
img1(1:100, 201:300, 1) = 0;
img1(1:100, 201:300, 2) = 0;
img1(1:100, 201:300, 3) = 225;

%orange
img1(101:200, 1:100, 1) = 225; 
img1(101:200, 1:100, 2) = 165;
img1(101:200, 1:100, 3) = 0;

%green
img1(101:200, 101:200, 1) = 0;
img1(101:200, 101:200, 2) = 225;
img1(101:200, 101:200, 3) = 0;

% violet
img1(101:200, 201:300, 1) = 143;
img1(101:200, 201:300, 2) = 0;
img1(101:200, 201:300, 3) = 225;

img = uint8(img1); 
imshow(img)