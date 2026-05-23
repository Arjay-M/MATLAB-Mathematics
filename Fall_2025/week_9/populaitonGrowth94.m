%plot the exponential growth of a population of bacteria
r = input("Enter the growth rate, as a decimal value:\n");
initPop = 1000;

%time array
t= 0:1000;

pop = initPop*exp(r*t);
%filter time and population array 
keepData = pop<=5000;
t = t(keepData);
pop = pop(keepData);
maxT = max(t);


%graph using subplots
subplot(2,1,1)
plot(t,pop);
grid
xlabel('time(days)');
ylabel("Population");
title("Exponantial growth");


subplot(2,1,2)
semilogy(t,pop);
grid
xlabel("time(days");
ylabel("Population");
title("Exponantial growth");
%report output
fprintf("This populaiton will reach five times its original size after %g days.\n",maxT);
