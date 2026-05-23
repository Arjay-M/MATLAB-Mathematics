%Practice applications of arrays
%Working with 2D arrawys of company data

compRev = [145 57 36; 215 87 38; 367 106 40; 302 91 42];

% Analyse the various index of the array
rev1W = compRev(1,2);
rev2S = compRev(3,3);
revQ3 = compRev(3,:);
revRetail = compRev(:,1);
rev1and2 = compRev(1:2,:);
rev3and4 = compRev(3:4, [1 3]);

%Use size function to create new variable
[numRows,numCols] = size(compRev); 

%Plotting mutiplr graphs from a 2D array
quarters = 1:4;
plot(quarters,compRev, '-+');
xlabel("Quarters");
ylabel("Revenue");
title("Company Reveneue")
sectors = ["Retail", "Wholesale", "Services "];
legend(sectors, 'Location','northwest');