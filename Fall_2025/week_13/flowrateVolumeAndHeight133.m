% flow rate, volume and height
%create arrays for time and flow rate
time = 0:10;
flowrate = [0 80 130 150 150 160 165 170 160 140 120];
vol = trapz(time,flowrate);
height = vol/100;
%report volume and height of the water
fprintf("The volume of the water is %.1f ft^3\n",vol)
fprintf("The height of the water is %.1f ft\n",height)






