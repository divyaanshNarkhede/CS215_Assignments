clc;
clearvars;

data=dlmread('XYZ.txt');
x=data(:,1);
y=data(:,2);
z=data(:,3);

n=length(z);

A=[x,y,ones(n,1)];

theta=(A'*A)\(A'*z);

a=theta(1);
b=theta(2);
c=theta(3);

mle=A*theta;

var=sum((z-mle).^2)/n;

fprintf('Predicted plane: z = %.6f x + %.6f y + %.6f\n', a, b, c);
fprintf('Estimated variance: %.6f\n', var);
