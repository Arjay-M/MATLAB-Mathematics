%comparing the trapz and integral functions 13.1

%create x and y arrays
 x = 0:2:4; %step side for the integral
 y = 3*sin(pi/4*x)+4; % this is the function for the integral or f(x)

%graph the function
subplot(5,1,2)
plot(x,y)
%caculating the area of the curve, note that this is the are under the
%curve
area2 = trapz(x,y);

%report the value of the approximation
fprintf("The integral for the interval size of 2 is %.2f\n",area2)

%% 1
 x = 0:1:4; 
 y = 3*sin(pi/4*x)+4; 
subplot(5,1,1)
plot(x,y)
area1 = trapz(x,y);
fprintf("The integral for the interval size of 2 is %.2f\n",area1)

%% 0.5
 x = 0:0.5:4; 
 y = 3*sin(pi/4*x)+4; 
subplot(5,1,3)
plot(x,y)
area0_5 = trapz(x,y);
fprintf("The integral for the interval size of 2 is %.2f\n",area0_5)

%% 0.1
 x = 0:0.1:4; 
 y = 3*sin(pi/4*x)+4; 
subplot(5,1,4)
plot(x,y)
area0_1 = trapz(x,y);
fprintf("The integral for the interval size of 2 is %.2f\n",area0_1)

%% 0.01
 x = 0:0.01:4; 
 y = 3*sin(pi/4*x)+4; 
subplot(5,1,5)
plot(x,y)
area0_01 = trapz(x,y);
fprintf("The integral for the interval size of 2 is %.2f\n",area0_01)

%% create a function handle and integrate the function
func = @(x)3*sin(pi/4*x)+4;
int_func = integral(func,0,4);
fprintf("the integral for the explicit function is: %.2f\n",int_func)