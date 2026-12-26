clc,clear
b=30;a=-30;
epsilon=0.2;g=0;
tau=2^-7;theta=2/3;
finalTime = 10;
T = round(finalTime/tau);N=128;
h=(b-a)/N;x=a:h:b;
x_0=x(1:N);y=a:h:b;y_0=y(1:N);
[X_0,Y_0]=ndgrid(x_0,y_0);

