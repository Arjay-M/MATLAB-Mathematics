%week 2 notes

%% compantRev
legend - Adds a label box to a plot for identifying data lines
% Syntax: legend('Label1', 'Label2', ..., 'Location', 'position')
% Example: @companyRev: legend('Retail', 'Wholesale', 'Services', 'Location', 'northwest')
% Labels match the order of plotted lines

[numRows, numCols] = size(compRev)
% Gets the number of rows and columns in the compRev matrix
% numRows → number of quarters (rows)
% numCols → number of sectors (columns)
% Example: If compRev is 4x3, then numRows = 4, numCols = 3

%% @bussCost
sum() - Adds elements of an array
% For vectors: returns total sum
% For matrices: sum(A) adds each column (returns row vector)
% Example:
%   v = [1 2 3];       sum(v) → 6
%   M = [1 2; 3 4];    sum(M) → [4 6]

 categoryCost(1) - Accesses the 1st element in the categoryCost array
% categoryCost is a row vector holding total costs by category:
% [Labor, Overhead, Material]
% So categoryCost(1) gives the total labor cost

%% distanceBtwpointrs
input() - Prompts user to enter a value during script execution
% Syntax: variable = input('Prompt message');
% Example: cord1 = input('Enter X coordinate: ');
% The user types a value which is stored in the variable cord1

%% salesfig

[sortempTotals, sortempTotalsInd] = sort(empTotals, 'descend');
% Sorts the empTotals array in descending order
% sortempTotals, holds the sorted sales totals (highest to lowest)
% sortempTotalsInd, holds the original indices of the sorted elements

 fprintf(...) prints the name of the top salesman and their sales amount:
%   names(sortempTotalsInd(1)) gives the name of the highest salesperson
%  sortempTotals(1) gives their total sales value

%% forcevactor
%calculate the vector
vector = cord2 - cord1;
length = norm(vector);
unit = vector/length;
forceVector = unit*force;

%% studentTestScore
%this is a combination of a 4 notes^^