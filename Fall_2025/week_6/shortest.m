%Determine the sortest time to bouy
minx = fminbnd(@timetobouy,0,100);
timeMin = timetobouy(minx);
fprintf("The man will reach the buoy in the shortest time (%.1f seconds) by first " + ...
    "walking %g meters down the shore before swimming./n",timeMin,minx);




