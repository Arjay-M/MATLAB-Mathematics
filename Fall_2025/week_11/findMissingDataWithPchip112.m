%interpolating time and temperature data
%set up the time and temperature arrays
time = 0:10;
temp = [72.5 78.1 86.4 92.3 110.6 111.5 109.3 110.2 110.5 109.9 110.2];

%plot the points and overlay using pchip 
plot(time,temp,'ob',LineWidth=2)
hold on
time_est = 0:0.1:10;
temp_pchip = pchip(time,temp,time_est);
plot(time_est, temp_pchip)
grid on

%find temperature at various times
temp_06 = pchip(time,temp,0.6);
temp_25 = pchip(time,temp,2.5);
temp_47 = pchip(time,temp,4.7);
temp_89 = pchip(time,temp,8.9);
fprintf('Time: 0.6sec/t %.1f\260F\n',temp_06);
fprintf('Time: 2.5sec/t %.1f\260F\n',temp_25);
fprintf('Time: 4.7sec/t %.1f\260F\n',temp_47);
fprintf('Time: 8.9sec/t %.1f\260F\n',temp_89);

%find specfic temperature
%using local arrays for values that is close to 
near75 = temp_pchip>74.9 & temp_pchip<75.1;
time75 = time_est(near75);

near85 = temp_pchip>84.8 & temp_pchip<85.2;
time85 = time_est(near85);

near90 = temp_pchip>89.9 & temp_pchip<91.2;
time90 = time_est(near90);

near105 = temp_pchip>104.7 & temp_pchip<105.3;
time105 = time_est(near105);

fprintf('Time: %.1fsec/t 75\260F\n',time75);
fprintf('Time: %.1fsec/t 85\260F\n',time85);
fprintf('Time: %.1fsec/t 90\260F\n',time90);
fprintf('Time: %.1fsec/t 105\260F\n',time105);

