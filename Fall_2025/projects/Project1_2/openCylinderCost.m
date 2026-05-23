function [cost, h] = openCylinderCost(r, V, unitCost)
% openCylinderCost  Cost ($) and height (cm) for an open-top cylinder
% INPUTS
% r: radius array (cm)
% V: volume (cm^3)
% unitCost: material cost ($/cm^2)
% OUTPUTS
% cost: total material cost for each r ($)
% h: matching height values (cm)

% Height from volume constraint V = pi*r^2*h
h = V ./ (pi * r.^2);

% Surface area (no top): base + side = pi*r^2 + 2*pi*r*h
A = pi*r.^2 + 2*pi*r.*h;

% Cost
cost = unitCost * A;
end