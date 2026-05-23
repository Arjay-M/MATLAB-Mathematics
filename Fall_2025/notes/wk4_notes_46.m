%These notes are for Finding the Minimum of a Function fminbnd:

function [costFence,L] = Costs46(R)

 R – Input: radius of a circular enclosure (in meters or other units).
 L – Length of fencing needed (usually the circumference): L = 2 * pi * R
 costFence – Total cost of the fence (e.g., cost per meter * L)
% L and costFence are defined as equations in a funtion.

%In function definitions/calls: [ ] = multiple outputs.
%In expressions: [ ] = build arrays or vectors.


minRadius = fminbnd(@Costs46,1,100);
[minCost,minLength] = Costs46(minRadius);

% fminbnd finds the value of R (radius) between 1 and 100 that minimizes the first output of Costs46, which is costFence.

findminbnd (@Costs46,1,100)% specfies the @cost46 the range from 1 to 10  0
% @Costs46 is a handle to the function Costs46.
% minRadius is the radius that gives the lowest cost.
% Calls the function Costs46 using minRadius found above.

% minCost stores the minimum fence cost.
% minLength stores the length of fencing needed for that radius.

