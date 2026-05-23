
minRadius = fminbnd(@Costs46,1,100);
[minCost,minLength] = Costs46(minRadius);
fprintf("To minimize the cost of a fence enclosing 1600 sq in ft., The length should" + ...
    "be %.2f\n",minLength);
fprintf("The radius should be %.2f ft. The cost will be $%2.f.\n",minRadius,minCost);

