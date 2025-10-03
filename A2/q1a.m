clc;
clearvars;

s_values=1:1000;
max_p=0;

for i=1:length(s_values)
    s=s_values(i);
    p=1-(1/s)^(1/s);
    max_p=max(max_p,p);
end

display(max_p);