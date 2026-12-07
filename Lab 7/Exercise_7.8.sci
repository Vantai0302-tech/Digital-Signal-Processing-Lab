clc;
close;
clear;

x = rand(1, 126);
g = rand(1, 126);

y1 = conv(x, g);

X = fft([x, zeros(1, 120)]);
G = fft([g, zeros(1, 120)]);
y2 = ifft(X .* G);

X = fft([x, zeros(1, 125)]);
G = fft([g, zeros(1, 125)]);
y3 = ifft(X .* G);

X = fft([x, zeros(1, 130)]);
G = fft([g, zeros(1, 130)]);
y4 = ifft(X .* G);

mprintf("Method 1: %d samples\n", length(y1));
mprintf("Method 2: %d samples - insufficient padding\n", length(y2));
mprintf("Method 3 error = %.3e\n", max(abs(y1-y3)));
mprintf("Method 4 error = %.3e\n", max(abs(y1-y4(1:251))));
mprintf("Method 4 tail = %.3e\n", max(abs(y4(252:256))));