clc;
clearvars;
close all;

%% Part (a)
mu=0;
std_dev=4;
data=mu + std_dev*randn(1000,1);

random_idx=randperm(1000);
train_data=data(random_idx(1:750));
val_data=data(random_idx(751:1000));

%% Part (c)
sigma_vals=[0.001,0.1,0.2,0.9,1,2,3,5,10,20,100];
ll = zeros(size(sigma_vals));

n_train=750;
n_val=250;

max_ll=-inf;
best_sigma=0;
for s = 1:length(sigma_vals)

    sigma=sigma_vals(s);
    log_likelihood=0;

    for j=1:n_val

        v=val_data(j);
        p_hat=0;

        for i=1:n_train
            t=train_data(i);
            p_hat=p_hat+(1/(sqrt(2*pi)*sigma))*exp(-(v-t)^2/(2*sigma^2));
        end

        p_hat=p_hat/n_train;
        log_likelihood=log_likelihood+log(p_hat);

    end

    ll(s) = log_likelihood;

    if log_likelihood > max_ll
        max_ll = log_likelihood;
        best_sigma = sigma;
    end
end

fprintf('The best sigma for (max LL) is: %.3f\n',best_sigma);

figure;
plot(log(sigma_vals), ll,'-ob');
title('Log-Likelihood vs. log(\sigma)');
xlabel('log(\sigma)');
ylabel('Log-Likelihood (LL) of Validation Set');
grid on;
hold on;

x_range=-8:0.1:8;
true_pdf=(1/(sqrt(2*pi)*std_dev)) * exp(-(x_range - mu).^2 / (2*std_dev^2));
kde_estimate_ll=zeros(1,length(x_range));

for xi = 1:length(x_range)
    x=x_range(xi);
    p_sum=0;
    for i = 1:n_train
        t=train_data(i);
        p_sum=p_sum+(1/(sqrt(2*pi)*best_sigma)) * exp(-(x - t)^2 / (2*best_sigma^2));
    end
    kde_estimate_ll(xi)=p_sum / n_train;
end

figure;
plot(x_range, true_pdf,'r-');
hold on;
plot(x_range, kde_estimate_ll,'b--');
title('KDE vs. True Density for Best \sigma (LL)');
xlabel('x');
ylabel('Probability Density');
legend('True Density', 'KDE Estimate');
grid on;


%% Part (d)
d_vals=zeros(size(sigma_vals));
p_true_val=(1/(sqrt(2*pi)*std_dev)) * exp(-(val_data - mu).^2 / (2*std_dev^2));

max_d=inf;
best_sigma_d=0;

for s = 1:length(sigma_vals)
    sigma=sigma_vals(s);
    p_hat_val=zeros(n_val,1);

    for j = 1:n_val
        v=val_data(j);
        p_hat=0;

        for i = 1:n_train
            t=train_data(i);
            p_hat=p_hat + (1/(sqrt(2*pi)*sigma)) * exp(-(v - t)^2 / (2*sigma^2));
        end

        p_hat_val(j)=p_hat/n_train;
    end

    D=sum((p_true_val-p_hat_val).^2);
    d_vals(s)=D;

    if D < max_d
        max_d=D;
        best_sigma_d=sigma;
    end
end

ll_idx = find(sigma_vals == best_sigma, 1);
d_for_ll_sigma = d_vals(ll_idx);
fprintf('The best sigma (for min D) is: %.3f\n',best_sigma_d);
fprintf('The D value for the sigma is: %f\n',d_for_ll_sigma);

figure;
plot(log(sigma_vals),d_vals,'-og');
title('Sum of Squared Errors (D) vs. log(\sigma)');
xlabel('log(\sigma)');
ylabel('Sum of Squared Errors (D)');
grid on;
hold on;

kde_estimate = zeros(1, length(x_range));
for xi = 1:length(x_range)
    x=x_range(xi);
    p_sum=0;
    
    for i = 1:n_train
        t=train_data(i);
        p_sum=p_sum + (1/(sqrt(2*pi)*best_sigma_d)) * exp(-(x - t)^2 / (2*best_sigma_d^2));
    end
    
    kde_estimate(xi)=p_sum/n_train;
end

figure;
plot(x_range,true_pdf,'r-');
hold on;
plot(x_range,kde_estimate,'b--');
title('KDE vs. True Density for Best \sigma (D)');
xlabel('x');
ylabel('Probability Density');
legend('True Density','KDE Estimate');
grid on;