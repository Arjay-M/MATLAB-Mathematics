%% 11.7 E

a1 = [2 -1 -1; 1 2 2; 3 1 1];
b1 = [8; 12; 20];
%rank(a)
rank1A = rank(a1);
x1rank = rank([a1 b1]);
x1ref = rref([a1 b1]);

%% 11.7 D

a2 = [1 1 1;1 2 -1;2 -1 -3];
b2 = [6;8;12];
%rank(a)
rank2A = rank(a2);
x2rank = rank([a2 b2]);
x2ref = rref([a2 b2]);


%% A

a3 = [5 -2;-10 4];
b3 = [6;-8];
rank3A = rank(a3);
x3rank = rank([a3 b3]);
x3ref = rref([a3 b3]);



%% B
a4 = [2 -3;4 -6];
b4 = [6;12];
rank4A = rank(a4);
x4rank = rank([a4 b4]);
x4ref = rref([a4 b4]);


%% C
a5 = [4 -3;5 -2];
b5 = [15;12];
rank5A = rank(a5);
x5rank = rank([a5 b5]);
x5ref = rref([a5 b5]);


%% F
a6 = [4 -2 -3; -2 1 2; 2 -1 -1];
b6 = [8; -6; 5];
rank6A = rank(a6);
x6rank = rank([a6 b6]);
x6ref = rref([a6 b6]);


%% G

a7 = [1 1 -1 -1;1 2 -2 -1;1 0 1 1; 2 -1 -1 1];
b7 = [6;4;6;8];
rank7A = rank(a7);
x7rank = rank([a7 b7]);
x7ref = rref([a7 b7]);


