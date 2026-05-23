%% 11.6 A
a = [2 3 -1;1 -4 2];
b = [6;8];
% x = inv(a)*b %x = a\b;
%z = rref ([a b]);
rref1 = rref([a b]);

%% 11.6 B
a2 = [6 -3 -2; 2 4 3; 8 1 1];
b2 = [24; -12; 12];

rref2 = rref([a2 b2]);

