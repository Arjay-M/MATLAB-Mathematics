%11.8 – Extra Practice for Next Week's Exam
%Finding the Best Function to Fit Data

x =[1 3 5 7 9 11];
y =[4 66 222 592 1304 2363];

%graphing linear 
subplot(3,1,1)
plot(x,y,"-r")
p = polyfit(x,y,1);
yFitLinear = polyval(p,x);
hold on
plot(x,yFitLinear,'-k')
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
loglog(x,yfitPower,'-b',MarkerSize=12);

% applying goodness of fit 10B
% calculate the coeffiecient of determination (r^2)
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
legend("Original Data","Exponential fit",Location = 'northwest')

%exponential function 
power = polyfit(x,log10(y),1);
m = power(1);
b = 10^(power(2));
yFitExp = b*10.^(m*x);
hold on 
semilogy(x,yFitExp,'-b',MarkerSize=12);

% calculate the coeffiecient of determination (r^2)
J3 = sum((yFitExp-y).^2);
S3 = sum ((y-mean(y)).^2);

r2Exp = 1 - J3/S3;

% getting best fit
rVal =[r2Linear,r2Power,r2Exp];
label = {'Linear' 'Power' 'Expoential'};
[bestFit,bestIndex] = max(rVal);

%% printed situations
fprintf("What data is mostly resembles a straight line?\n");
fprintf("A: Rectilinear Scale (linear)\n");
fprintf("B: Loglog Scale (power)\n");
fprintf("C: Semilogy Scale (exponential)\n");
fprintf("D: Exit the Program\n>>");
choice = input('','s');
while (choice~='A'&& choice~='B'&& choice~='C'&& choice~='D'&& choice)
choice = input('That was not a vaild selection, please enter A,B,C,or D\n>>','s');
choice = upper(choice);
end

switch choice
   case "A"
        fprintf("The best fit function for Linear model was R^2 = %.3f\n",r2Linear)
   case "B"
        fprintf("The best fit function for Power model was R^2 = %.3f\n",r2Power)

   case "C"
        fprintf("The best fit function for Exponential model was R^2 = %.3f\n",r2Exp)

   case "D"
       return
end

fprintf("The model with the highest R^2 is the %s model with R^2= %.3f\n",label{bestIndex},bestFit);