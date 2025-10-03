clc;
clearvars;

i1=double(imread('T1.jpg'));
i2=255*(i1.^2)/max(i1(:).^2)+1;
image_size=size(i1);
rows=image_size(1);
cols=image_size(2);

tx_range=-10:10;
rho=zeros(size(tx_range));
qmi=zeros(size(tx_range));
mi=zeros(size(tx_range));

bin_width=10;
num_bins=26;

for i=1:length(tx_range)
    tx=tx_range(i);
    i2_shifted=zeros(rows,cols);

    if tx>=0
       i2_shifted(:,(tx+1):cols)=i2(:,1:(cols-tx));
       valid_i1=i1(:,(tx+1):cols);
        valid_i2=i2_shifted(:,(tx+1):cols);
    else
        shift=abs(tx);
        i2_shifted(:,1:(cols-shift))=i2(:,(shift+1):cols);
        valid_i1=i1(:,1:(cols-shift));
        valid_i2=i2_shifted(:,1:(cols-shift));
    end

    v1=valid_i1(:);
    v2=valid_i2(:);

    mean_v1=sum(v1)/length(v1);
    mean_v2=sum(v2)/length(v2);
    
    cov=sum((v1-mean_v1).*(v2-mean_v2))/(length(v1)-1);
    std_v1=sqrt(sum((v1-mean_v1).^2)/(length(v1)-1));
    std_v2=sqrt(sum((v2-mean_v2).^2)/(length(v2)-1));

    rho(i)=cov/(std_v1*std_v2);

    joint_hist=zeros(num_bins,num_bins);

    for j=1:length(v1)
        
        row_num=floor(v1(j)/bin_width)+1;
        col_num=floor(v2(j)/bin_width)+1;

        row_num=min(max(row_num,1),num_bins);
        col_num=min(max(col_num,1),num_bins);

        joint_hist(row_num,col_num)=joint_hist(row_num,col_num)+1;
    end

    p_joint=joint_hist/sum(joint_hist(:));
    p1=sum(p_joint,2); 
    p2=sum(p_joint,1);

    p1_p2=p1*p2;

    qmi(i)=sum(sum((p_joint-p1_p2).^2));

    valid_bins=p_joint>0;
    mi_term=p_joint(valid_bins).*log(p_joint(valid_bins)./p1_p2(valid_bins));
    mi(i)=sum(mi_term);

end

figure;

subplot(3,1,1);
plot(tx_range,rho,'-o');
title('Correlation Coefficient (\rho)');
ylabel('\rho');
grid on;

subplot(3,1,2);
plot(tx_range,qmi,'-o');
title('Quadratic Mutual Information (QMI)');
ylabel('QMI');
grid on;

subplot(3,1,3);
plot(tx_range,mi,'-o');
title('Mutual Information (MI)');
xlabel('Shift tx (pixels)');
ylabel('MI');
grid on;
