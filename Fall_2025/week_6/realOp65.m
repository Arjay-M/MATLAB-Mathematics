price_A =[19,18,22,21,25,19,17,21,27,29];
price_B =[22,17,20,19,24,18,16,25,28,27];
Price_C =[17,13,22,23,19,17,20,21,24,28];

%create a logical array comparing A to B and A to C
ab = price_A>price_B;
ac = price_A>Price_C;

%find the number od days for each situations
BandC = sum(ab&ac);
BorC = sum(ab|ac);
%BXorC = xor(ab,ac);
BXorC = sum(xor(ab,ac));

%report output
fprintf ("There was %g days when the price of stock  A was greater than both stock B and C.\n",BandC);
fprintf ("There was %g days when the price of stock A was above either stock B or stock C.\n",BorC);
fprintf ("There was %g days when the price of stock A was above either B or stock C, but not for %.g days.\n",BXorC);



