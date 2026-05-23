%test 2 probelm 4 fitting a function

%x and y table
x =  [0.5 1 1.5 2 2.5 3 3.5 4 4.5 5 5.5];
y = [0.21 0.35 0.49 0.53 0.70 0.88 1.26 1.61 2.00 2.53 3.42];

%% graphing linear 
subplot(3,1,1)
plot(x,y,"-r")
p = polyfit(x,y,1);
yFitLinear = polyval(p,x);
hold on
plot(x,yFitLinear,'-b')
grid on
title("Rectilinear Scale")
xlabel('x')
ylabel('y')
legend("Original Data","Linear fit",Location="northwest")

%best fit for linear
J1=sum((yFitLinear-y).^2);
S1 = sum ((y-mean(y)).^2);

r2Linear = 1-J1/S1;

%% graphing loglog
subplot(3,1,2)
loglog(x,y,'-r')
grid on
title("Loglog Scale")
xlabel('x')
ylabel('y')
legend("Original Data","Loglog fit",Location="northwest")

%best fit for loglog
p =polyfit(log10(x),log(y),1);
m =p(1);
b = 10^p(2);

yfitPower = b*x.^m;
hold on
loglog(x,yfitPower,'-m',MarkerSize=12);

% applying goodness of fit
J2 = sum((yfitPower-y).^2);
S2 = sum ((y-mean(y)).^2);

r2Power = 1 - J2/S2;

%% graphing semiology

subplot(3,1,3)
semilogy(x,y,'-r');
grid on
title('Semilogy Scale')
xlabel('x')
ylabel('y')

%exponential function 
power = polyfit(x,log10(y),1);
m = power(1);
b = 10^(power(2));
yFitExp = b*10.^(m*x);
hold on 
semilogy(x,yFitExp,'-k',MarkerSize=12);
legend("Original Data","Exponetial fit",Location="northwest")

%goodness to fit
J3 = sum((yFitExp-y).^2);
S3 = sum ((y-mean(y)).^2);

r2Exp = 1 - J3/S3;

% getting best fit
rVal =[r2Linear,r2Power,r2Exp];
label = {'Linear' 'Power' 'Expoential'};
[bestFit,bestIndex] = max(rVal);

fprintf("This data that fits best to a %s function discribed by y=%.3f\n",label{bestIndex},bestFit);
 
subplot(3,1,1)
 semilogy(x,yFitExp,'-k',MarkerSize=12);
 legend("Original Data","Linear fit",'Best Fit',Location="northwest")

 subplot(3,1,2)
 semilogy(x,yFitExp,'-k',MarkerSize=12);
legend("Original Data","Loglog fit",'Best Fit',Location="northwest")
