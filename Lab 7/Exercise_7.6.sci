clc;
close;
clear;

function y = circular_fft(x, h)
    if length(x) <> length(h) then
        error("Sequences must have equal lengths.");
    end

    y = ifft(fft(x) .* fft(h));
endfunction

function y = circular_direct(x, h)
    N = length(x);

    if N <> length(h) then
        error("Sequences must have equal lengths.");
    end

    y = zeros(1, N);

    for n = 0:N-1
        for k = 0:N-1
            j = pmodulo(n-k, N);
            y(n+1) = y(n+1) + x(k+1)*h(j+1);
        end
    end
endfunction

x = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = circular_fft(x, h);
y_direct = circular_direct(x, h);

disp("Input x = ");
disp(x);

disp("Input h = ");
disp(h);

disp("FFT: ");
disp(y_fft);

disp("Direct: ");
disp(y_direct);