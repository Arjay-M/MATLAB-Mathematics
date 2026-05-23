function [costFence,L] = Costs46(R)
%function that will calculate the cost length of the enlocuse when the
%radius is given

L = (1600 - 0.5*pi*R.^2)/(2*R);
costFence = 30*(2*R+2*L)+40*(pi*R);
end