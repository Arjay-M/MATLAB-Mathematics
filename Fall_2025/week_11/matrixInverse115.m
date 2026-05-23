%% 11.5 A
a = [2 9;3 -4];
b = [5;7];

%x = a\b; 

% row echolon method
x1ref = rref([a b]);

% inverse method
x1inv = inv(a)*b;


%% 11.5 B
a2 = [-8 -5;-2 7];
b2 = [4;10];

%x = a\b;, the oppisite of the inverse method

% row echolon method
x2ref = rref([a2 b2]);

% inverse method
x2inv = inv(a2)*b2;

%% 11.5 C
a3 = [12 -5 0;-3 4 7; 6 2 3]; % for the 1st array we pu nothing(0) beucase there is no x_3, array must also be the same size
b3 = [11;-3;22];

%x = a\b; 

% row echolon method
x3ref = rref([a3 b3]);

% inverse method
x3inv = inv(a3)*b3;

%% 11.5 D
a4 = [6 -3 4; 12 5 -7; -5 2 6];
b4 = [41; -26; 16];

%x = a\b; 

% row echolon method
x4ref = rref([a4 b4]);

% inverse method
x4inv = inv(a4)*b4;

