%solving satitics problem for shortest allawable length of LAC

%set given values
D = 6;
LAB =3;
W=2000;
%counter variable to set indices of array
count = 1;

%Use forloop cycle throught all values of LAC from 3 to 6.7
% acos means inverse cosine
for LAC=3.1:0.1:6.7
    theta = acos((D^2+LAB^2-LAC^2)/(2*D*LAB));
    phi = asin ((LAB*sin(theta))/LAC);

    A = [-cos(theta) cos(phi); sin(theta) sin(phi)];
    b= [0;W];
    sol =rref([A b]);
    TAB(count) = sol(1,3);
    TAC(count) = sol (2,3);
    LACarray(count)=LAC;
    count=count+1;
end

%trim arrays to only keep values that meet conditions
meetConditions =  TAB<2000&TAC<2000;
LACarray = LACarray(meetConditions);
TAC=TAC(meetConditions);
TAB = TAB(meetConditions);

%report results
fprintf("The shortest length of LAc that will meet the conditions is\n")
fprintf("%g ft.",min(LACarray))
fprintf("The tension in cable AB will be %.0f lb.\n", TAB(1))
fprintf("The tension in cable AC will be %.0f lb.\n", TAC(1))