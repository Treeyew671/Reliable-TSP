
function [p_stable,p_unsta,p_rr,p_cr]=PerformanceEvaluate(target,result,pclass,nclass)

tp=0;fn=0;tn=0;fp=0;
for ii=1:size(target,1)
    if target(ii)==pclass && result(ii)==pclass
        tp=tp+1;
    elseif target(ii)==pclass && result(ii)==nclass
        fn=fn+1;
    elseif target(ii)==nclass && result(ii)==nclass 
        tn=tn+1;
    elseif  target(ii)==nclass && result(ii)==pclass 
        fp=fp+1;
    end
end

% p_relia=(tp+tn)/(tp+tn+fp+fn);
p_unsta=1-fn/(tp+fn);
p_stable=1-fp/(tn+fp);
p_rr=1-(tp+tn+fp+fn)/size(target,1);
p_cr=(tn+tp)/(tp+tn+fp+fn);

end