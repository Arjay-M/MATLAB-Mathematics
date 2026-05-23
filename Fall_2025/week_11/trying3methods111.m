%Trying the 3 method of interpolation 11.1
%create x and y arrays
x = [1 3 4 5 9];
y = [6 3 6 7 9];

% create x_est arrays 
x_est = 1:0.1:9;

%linear interpolation
y_linear = interp1(x,y,x_est);
subplot(3,1,1)
plot(x,y,'sr',LineWidth=2)
hold on
plot(x_est, y_linear)

xlim([0 10])
ylim([0 10])
title('Linear interpolation')

%cubic spline interpolation
y_spline = spline(x,y,x_est); %or interp1(x,y,spline)
subplot(3,1,2)
plot(x,y,'or',LineWidth=2)
hold on
plot(x_est, y_spline)

xlim([0 10])
ylim([0 10])
title('cubic spline interpolation')

%polar interpretation
y_pchip = pchip(x,y,x_est);
subplot(3,1,3)
plot(x,y,'og',LineWidth=2)
hold on
plot(x_est, y_pchip)

xlim([0 10])
ylim([0 10])
title('Pchip interpolation')








