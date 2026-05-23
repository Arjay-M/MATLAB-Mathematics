%read the data from an excel file and analyse
pigWeights = xlsread('PigWeights.xlsx');
%creata a coum array for ID and weights
ID = pigWeights(:,1);
weights = pigWeights(:,2);

[maxwt,indexMax] = max(weights);
fprintf('The pig with with ID#%g was the heaviest at a weight of %glbs. \n',ID(indexMax),maxwt);
[minwt,indexMin] = min(weights);
fprintf('The pig with with ID#%g was the lightest at a weight of %glbs. \n',ID(indexMin),minwt);

avgwt = mean(weights);
fprintf('The average ping weight is %.1f  lbs.\n',avgwt);

%Sort the ID and weights
[sortID,sortIndice] = sort(ID);
sortWeigths = weights (sortIndice);
fprintf('\n\tID # \t Weights\n');
newTable = [sortID,sortWeigths];
fprintf("%10g\t%g\n",newTable');


