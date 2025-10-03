clc;
clearvars;
x=-3:0.02:3;
yClean=(6.5).*sin(((2.1).*x)+(pi/3));
yCorrupted=(6.5).*sin(((2.1).*x)+(pi/3));

l=length(x);
mask=randperm(l,round(0.3*l));
m=length(mask);



for i=1:m 
    yCorrupted(mask(i))=randi([100,120]);
end

yMedian=zeros(size(x));
yMean=zeros(size(x));
yQuartile=zeros(size(x));

for i=1:l
    left=max(1,i-8);
    right=min(l,i+8);
    near=yCorrupted(left:right);
    yMedian(i)=median(near);
    yMean(i)=mean(near);
    yQuartile(i)=prctile(near,25);
end

figure;
hold on;
p1=plot(x,yClean,'r-', 'DisplayName', 'Clean');
p2=plot(x,yCorrupted,'b-', 'DisplayName', 'Corrupted');
p3=plot(x,yMedian,'g-', 'DisplayName', 'Median');
p4=plot(x,yMean,'m-', 'DisplayName', 'Mean');
p5=plot(x,yQuartile,'y-', 'DisplayName', 'Quartile');
legend('Location', 'southeast');
hold off;

rmseMedian=sum((yClean-yMedian).^2)/sum(yClean.^2);
rmseMean=sum((yClean-yMean).^2)/sum(yClean.^2);
rmseQuartile=sum((yClean-yQuartile).^2)/sum(yClean.^2);

display(rmseMedian);
display(rmseMean);
display(rmseQuartile);

