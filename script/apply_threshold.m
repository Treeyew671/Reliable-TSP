function labels = apply_threshold(probs, thresh_unstable, thresh_stable)
    labels = zeros(size(probs,1),1);
    for nn = 1:size(probs,1)
        if probs(nn,2) >= probs(nn,1) && probs(nn,2) > thresh_unstable
            labels(nn,1) = 1;
        elseif probs(nn,2) < probs(nn,1) && probs(nn,1) > thresh_stable
            labels(nn,1) = -1;
        else
            labels(nn,1) = 0;
        end
    end
end