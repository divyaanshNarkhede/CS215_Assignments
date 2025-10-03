clc;
clearvars;

n=1000;
p_values=[1e-4,5e-4,0.001,0.005,0.01,0.02,0.05,0.08,0.1,0.2];

a=zeros(1,10);
b=zeros(1,10);

for idx=1:10
    p=p_values(idx);
    min_T=inf;
    for s=1:n
        ts=(n/s)+n*(1-(1-p)^s);
        if ts<min_T
            min_T=ts;
        end
    end
    a(idx)=min_T;

    min_T=inf;
    for T1=1:n
        pi=1/(n-1)*p;
        T= T1 + n*p*(1 - (1-pi)^T1) + n*(1-p)*((pi*(1 - (1-(pi*p))^(n-1)))^T1);
        if T<min_T
            min_T=T;
        end
    end
    b(idx)=min_T;

end

figure;
plot(p_values, a, 'o-b');
xlabel('Prevalence rate p');
ylabel('Expected number of tests');
title('Part (a): Fixed Pooling');
grid on;

figure;
plot(p_values, b, 'o-r');
xlabel('Prevalence rate p');
ylabel('Expected number of tests');
title('Part (b): Random Probability Pooling');
grid on;

