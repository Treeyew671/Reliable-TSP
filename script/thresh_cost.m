

%%%阈值优化程序%%%
function y=thresh_cost(x,class_probs_valid,validtarget)

thresh_unstable=x(1);
thresh_stable=x(2);

% unstable_th=thresh_unstable*max(f_validbest);
% stable_th=thresh_stable*min(f_validbest);

label_threshold=zeros(size(class_probs_valid,1),1);

for nn=1:size(class_probs_valid,1)
    if class_probs_valid(nn,2)>=class_probs_valid(nn,1) && class_probs_valid(nn,2)>thresh_unstable
        label_threshold(nn,1)=1;
    elseif class_probs_valid(nn,2)<class_probs_valid(nn,1) && class_probs_valid(nn,1)>thresh_stable
        label_threshold(nn,1)=-1;
    else
        label_threshold(nn,1)=0;
    end
end

[p_stable,p_unsta,p_reject] = PerformanceEvaluate(validtarget,label_threshold,1,-1);

y(1)=-p_stable+10^5*(1-p_unsta);
% y(1,1)=1;
y(2,1)=p_reject;
