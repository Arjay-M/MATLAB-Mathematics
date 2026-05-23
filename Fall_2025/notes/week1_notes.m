% week 1 notes

%% Calculate Maximum Height: maxHeightOFBallToss

v0 - %Initial speed in meters per second (user input)
maxHt - %Maximum height the object reaches, calculated as: (v0^2)/19.6
fprintf - %Prints the initial speed and max height result to the screen

%%  Calculate Pressure in PSI and Pascals: pressureCalc

forceN - Force in Newtons, converted from pounds (forceLbs * 4.4482)
lengthMet - Length in meters, converted from inches (lengthIn * 0.0254)
widthMet - Width in meters, converted from inches (widthIn * 0.0254)
pressurePSI - Pressure in PSI: forceLbs / (lengthIn * widthIn)
pressurePa - Pressure in Pascals: forceN / (lengthMet * widthMet)
fprintf - Displays pressure in both PSI and Pa

%% Plot Projectile Motion: ProjectileMG

 h0 - Initial height in meters (user input)
 v0 - Initial speed in m/s (user input; reused from earlier)
 theta - Launch angle in degrees (user input)
 t - Time array from 0 to 3 seconds with 0.1 s interval
 h - Height at each time t using projectile motion formula:
     h = -4.9*t.^2 + (v0*sind(theta))*t + h0
 plot - Plots height vs. time with labeled axes and grid

%% Calculate Student Wages: wageCalc

 numHours - Number of hours worked this week (user input)
 payRate - Hourly pay rate in dollars (user input)
 taxRate - Tax rate as a percentage (user input)
 decTaxRate - Decimal form of tax rate: taxRate / 100
 wages - Total pay before tax: numHours * payRate
 taxes - Amount of tax: wages * decTaxRate
 netWage - Final pay after tax: wages - taxes
 fprintf - Displays total pay, tax deducted, and net wage
