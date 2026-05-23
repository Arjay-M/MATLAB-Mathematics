%create your own greyscale pattern

%creating arrays for the image size
img1 = zeros(300,250);
%assign the brightness value for each strip of the image
%if you want the image in a vertical, switch the array in this order
%(:,1:50) = 0;
img1(1:50,:) = 0;
img1(51:100,:) = 50;
img1(101:150,:) = 100;
img1(151:200,:) = 150;
img1(201:250,:) = 200;
img1(251:300,:) = 250;

%use for loop to recreate the brightness assignment
for i = 0:50:250
    img1(i+1:i+50,:)=i;
end

img1 = uint8(img1); %uint8 stores intergers from 0 to 255
%dispaly the image
imshow(img1)



