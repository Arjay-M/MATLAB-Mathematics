% week 11 notes


%pchp(piecewise continuous hermite polunomail fit) interpolation, preserves
%the slopes local max and mins 

%cubic spline interpolation

%% MatLAb funtions
%x,y are for individual datat points
% x_est = values at which want to determine the values of the funtion
% y_est = the vaules of y to match the x_est values

Linear interpolation: y_est = 
%%
% Spline → smooth and continuous, but can overshoot.
%create the array for time and temperatureex 113
temp_spline = spline(time,temp,time_est);

% PCHIP → realistic shape, preserves slopes, no overshoot.
%polar interpretation ex 111
y_pchip = pchip(x,y,x_est);
%% 11B notes

%writing system of equations in matrix form
2x_1 + 9x_2 = 5 ->  [2 9 ; 3 -4] = [ x_1; x_2] = [5;7] -> Ax=b
3x_1 - 4x_2  = 7 -> 

%finding the reduced form in row echelon form:
A = [1 2 3; 3 -1 2; 4 1 5];
b = [6 ; -4 ; 2];
C = rref([A b]);