% Given constants
V = 4000;
% cm^3
unitCost = 0.03;
% $/cm^2

% Radius array (cm)
r = 1:0.1:40;

% Call the function to get cost array and corresponding heights
[cost, h] = openCylinderCost(r, V, unitCost);

% Find minimum cost and where it occurs
[minCost, idx] = min(cost);
rMin = r(idx);
hMin = h(idx);

% Report (radius/height to 3 significant figures, cost to 2 decimals)
fprintf("The lowest-cost cylinder has a radius of %.3g cm and a height of %.3g cm,\n", rMin, hMin);
fprintf("with a material cost of $%.2f.\n", minCost);

% Plot cost vs radius and mark the minimum with an 'x'
figure;
plot(r, cost, 'LineWidth', 1.5); hold on;
plot(rMin, minCost, 'x', 'MarkerSize', 10, 'LineWidth', 2);
grid on;
title('Cost of Open Cylinder vs. Radius');
xlabel('Radius (cm)');
ylabel('Cost ($)');
legend('Cost(r)', 'Minimum', 'Location', 'best');