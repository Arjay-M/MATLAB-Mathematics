% week 3 notes

%% closeDisToPoint
%calculating closest distance to a point
%define the variables x and y 
x=-10:0.1:30;
y=2*x-10;
dist = sqrt((x-5).^2+(y+10).^2);
[minDist,index] = min(dist);

%% divpoly
deconv - %Performs polynomial deconvolution (polynomial division)
% Syntax: [quotient, remainder] = deconv(dividend, divisor)
%
% Given two polynomials represented by their coefficients:
% - dividend: numerator polynomial coefficients
% - divisor: denominator polynomial coefficients
%
% Returns:
% - quotient: result of dividing dividend by divisor
% - remainder: what's left after division
%
 Example:
%   [q, r] = deconv([1 3 2], [1 1]) 
%   divides (x^2 + 3x + 2) by (x + 1)

%% @graphpolypractice
 plot(cubicroots, [0 0 0], '-x')
% Plots points with x-coordinates from 'cubicroots' and y-coordinates all zero
% '-x' means plot with a line and mark each point with an 'x'
%
% This is often used to show the roots of a cubic polynomial on the x-axis
% since their y-value (function value) at the root is zero.
 x = range(1):0.1:range(2);
% Creates a vector x starting from range(1) to range(2) with steps of 0.1
% Example: If range = [0 5], then x = 0, 0.1, 0.2, ..., 5
grid -% adds lines to graph

%% @polymuli
prod = conv(bin1, bin2);
% Performs convolution of two vectors bin1 and bin2
% Commonly used to multiply two polynomials represented by their coefficients
% The result, prod, is the coefficient vector of the product polynomial

%% @polyroots
quadroots = roots(coeff);
% coeff is a vector of polynomial coefficients, starting with highest degree term
 roots() - Finds the roots (solutions) of a polynomial

%% @prodAndPayrollCalc
%This is a comination of sum(), muliplicaiton, and division
[maxValue, index] = max(array);
% Finds the maximum value in 'array' and its index position
 maxValue - the largest element in the array
 index - the position of maxValue in the array