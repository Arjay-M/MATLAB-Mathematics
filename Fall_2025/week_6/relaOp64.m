%determining the candiate for the next round 
names = ["Jaskson", "Amelia", "Jorge", "Elizabeth";"Felpe", "Steven", "Lisa", "Hayley";"jesse" "Rogelio" "Angelica" "Janet"];
votes = [123 98 87 103; 76 112 90 67; 109 91 100 121];
% logical array for values >=100
qualify = votes>=100;
%filter names and votes arrays to keep only those with at least 100 votes

qualiName = names(qualify);
qualiVotes = votes(qualify);
%combine the qualifiying names and votes into one array
tableData = [qualiName,qualiVotes]';
%create a table for those that qualified

fprintf('Name:\t\t# of Vote;\n');
fprintf('%12s\t\t%s\n',tableData);