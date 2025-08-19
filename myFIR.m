function filter_coeff = myFIR(n, Wn)   % n: filter order  & Wn: normalized cutoff frequency
    
    M = n/2;
    h = sinc((Wn/pi) * (-M:M));
    windows = {'hamming', 'hanning', 'rectwin', 'kaiser', 'blackman', 'gausswin'};
    kaiserBeta = 0.5; 
    gaussStd = 2.5; 
    bestWindow = '';
    bestScore = Inf;

    % choosing best window to use depending on order and normalized cutoff frequency
    for wType = windows
        switch wType{1}
            case 'hamming'
                w = hamming(n+1)';
            case 'hanning'
                w = hanning(n+1)';
            case 'rectwin'
                w = rectwin(n+1)';
            case 'kaiser'
                w = kaiser(n+1, kaiserBeta)';
            case 'blackman'
                w = blackman(n+1)';
            case 'gausswin'
                w = gausswin(n+1, gaussStd)';
        end

        b_temp = h .* w;
        b_temp = b_temp / sum(b_temp);

        % Evaluate the filter (minimum side lobe level)
        [H, ~] = freqz(b_temp, 1, 1024);
        score = max(abs(H(n/2+2:end))); % Max sidelobe level

        % Update best window
        if score < bestScore
            bestScore = score;
            bestWindow = wType{1};
            filter_coeff = b_temp;
        end
    end
    fprintf('Best window: %s\n', bestWindow);
end