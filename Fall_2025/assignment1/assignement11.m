%assignment 1: 1. polynomails and plotting

%determining the zeros of the polynomail
coeff = [1 -2 -21 38 80 -96];
rootsOfCoeff =  roots(coeff);

% plot the zeros
plot(rootsOfCoeff,zeros(size(rootsOfCoeff)),'x','Markersize',12)
hold on
% graphing the polynomial
x = -5:0.1:5;
y = polyval(coeff,x);
ylim([-400 400])
plot(x,y,'-')
title ("Fifth Order Polynomial Equation Graph")
grid on
xlabel('x')
ylabel('y')



