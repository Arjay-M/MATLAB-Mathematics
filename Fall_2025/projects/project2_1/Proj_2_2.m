% Fitting Data to a Function

% read data
T = readtable('PopulationData.xlsx','VariableNamingRule','preserve');

% columns: Year, Population
x = T{:,1};
y = T{:,2};

% quick views: points only
figure;

subplot(3,1,1);
plot(x, y, 'o');
grid on;
title('Linear');
xlabel('Year');
ylabel('Population');

subplot(3,1,2);
loglog(x, y, 'o');
grid on;
title('Log-Log');
xlabel('Year');
ylabel('Population');

subplot(3,1,3);
semilogy(x, y, 'o');
grid on;
title('Semi-log (y)');
xlabel('Year');
ylabel('Population');

% fits and R^2
% linear
% y = m*x + b
pL  = polyfit(x,y,1);
yL  = polyval(pL,x);
r2L = 1 - sum((y-yL).^2)/sum((y-mean(y)).^2);

% power
% y = a*x^b
pP  = polyfit(log(x),log(y),1);
aP  = exp(pP(2));  bP = pP(1);
yP  = aP*x.^bP;
r2P = 1 - sum((y-yP).^2)/sum((y-mean(y)).^2);

% exponential
% y = a*exp(b*x)
pE  = polyfit(x,log(y),1);
aE  = exp(pE(2));  bE = pE(1);
yE  = aE*exp(bE*x);
r2E = 1 - sum((y-yE).^2)/sum((y-mean(y)).^2);

% choose best fit
[r2Best, k] = max([r2L r2P r2E]);

% overlay best fit on appropriate axes
figure;
xx = linspace(min(x),max(x),400);

% will fill these in the switch:
eqStr = '';
y2050 = NaN;

switch k
    case 1  % linear
        plot(x,y,'o'); hold on;
        plot(xx, polyval(pL,xx), 'LineWidth',1.5);
        % equation string with correct sign on intercept
        eqStr = sprintf('y = %.3e x %+.3e', pL(1), pL(2));
        y2050 = polyval(pL,2050);

    case 2  % power
        loglog(x,y,'o'); hold on;
        loglog(xx, aP*xx.^bP, 'LineWidth',1.5);
        eqStr = sprintf('y = %.3e x^{%.3e}', aP, bP);
        y2050 = aP*2050.^bP;

    case 3  % exponential
        semilogy(x,y,'o'); hold on;
        semilogy(xx, aE*exp(bE*xx), 'LineWidth',1.5);
        eqStr = sprintf('y = %.3e * e^{%.3e x}', aE, bE);
        y2050 = aE*exp(bE*2050);
end

grid on;
xlabel('Year');
ylabel('Population');

% one dynamic title for whichever fit won
typesTitle = {'Linear','Power','Exponential'};
title(sprintf('Best Fit: %s', typesTitle{k}));

legend('Data','Best-fit','Location','best');

% Report
types = {'linear','power','exponential'};
fprintf('This data fits best to a %s function, described by %s.\n', types{k}, eqStr);
fprintf('R^2 = %.4f\n', r2Best);
fprintf('The predicted world population in 2050 is %.3f (or %.1f billion).\n', y2050, y2050/1e9);