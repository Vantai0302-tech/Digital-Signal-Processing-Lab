clc;
close;
clear;

function y = linear_fft(x, h)
    Nx = length(x);
    Nh = length(h);
    L = Nx + Nh - 1;

    xpad = [x, zeros(1, L-Nx)];
    hpad = [h, zeros(1, L-Nh)];

    y = ifft(fft(xpad) .* fft(hpad));
endfunction

x = [1, 2, 3, 4];
h = [1, 0, -1];

y_fft = linear_fft(x, h);
y_conv = conv(x, h);

disp("Input x = ");
disp(x);

disp("Input h = ");
disp(h);

disp("Linear convolution using FFT (zero-padding): ");
disp(y_fft);

disp("Linear convolution using conv: ");
disp(y_conv);