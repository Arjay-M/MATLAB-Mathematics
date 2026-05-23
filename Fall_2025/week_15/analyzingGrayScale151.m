%analyzing a gray scale image file
load grayscale.mat
%display the original image 
subplot(2,2,1)
imshow(grayscale)
title("Original image")
%create a logical array to determine which pixels have a brightness greater
%than 180
greater80 = grayscale>180;
greater80 = greater80*225;
greater80 = uint8(greater80); % converts into uint8 for value
%display the new image
subplot(2,2,2)
imshow(greater80)
title('Pixels greater than 180')

%display image 3
greater210 = grayscale>210;
greater210 = greater210*225;
greater210 = uint8(greater210); 
%display the new image
subplot(2,2,3)
imshow(greater210)
title('Pixels greater than 210')

%display image 4
greater240 = grayscale>240;
greater240 = greater240*225;
greater240 = uint8(greater240); 
%display the new image
subplot(2,2,4)
imshow(greater240)
title('Pixels greater than 240')
