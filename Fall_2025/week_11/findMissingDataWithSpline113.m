%find the missing temperature 
%create the array for time and temperature

time = 1:12;
temp = [10 9 18 24 NaN 21 20 18 NaN 15 13 11];

plot(time,temp,'+b',MarkerSize=4,LineWidth=2)
hold on
time_est = 1:0.1:12;
temp_spline = spline(time,temp,time_est);
plot(time_est, temp_spline)
grid on

%find temperature at various times
temp_5 = spline(time,temp,5);
temp_9 = spline(time,temp,9);

fprintf('The approximate temp at 5pm was %.1f%cC\n',temp_5,char(176));
fprintf('The approximate temp at 9pm was %.1f%cC\n',temp_9,char(176));
