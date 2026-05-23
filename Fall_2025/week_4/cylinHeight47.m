
minRadius = fminbnd(@cylinder47,0.01,100);
[minCost,minHeight] = cylinder47(minRadius);
fprintf("The minimum cost is $%.2f, the radius is %.2f and the height is %.2fm\n.", minCost, minRadius,minHeight);