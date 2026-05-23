function [increase,newValue] = PercentIncrease(originalValue,percentIncrease)
%afuntion with multiple inputs and outputs
increase = originalValue*percentIncrease/100;
newValue = originalValue+increase;
end

