%% Discrete-time basic signals (stem + labels)
% Author: Juan Rodriguez Esteban
clear; close all; clc;

%% Common index axis (finite support for discrete n)
n_min = -10;                 % left limit for n
n_max =  10;                 % right limit for n
n     = n_min:n_max;         % integer index vector

%% Helpers: unit step u[n] (u[0]=1) and unit impulse δ[n]
u  = double(n >= 0);         % 1 for n>=0, 0 otherwise
dn = double(n == 0);         % 1 at n=0, 0 otherwise

%% 1) Unit Impulse δ[n]
figure; 
stem(n, dn, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title('Unit Impulse \delta[n]');
ylim([-0.1, 1.2]); xlim([n_min n_max]);

%% 2) Unit Step u[n]
figure;
stem(n, u, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title('Unit Step u[n] with u[0]=1');
ylim([-0.2, 1.2]); xlim([n_min n_max]);

%% 3) Unit Ramp r[n] = n·u[n]
r = n .* u;                  % 0 for n<0, equals n for n>=0
figure;
stem(n, r, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title('Unit Ramp r[n] = n\,u[n]');
xlim([n_min n_max]);

%% 4) Exponential Signal x[n] = A·α^n·u[n]  (decaying example: 0<α<1)
A     = 1;                   % amplitude
alpha = 0.8;                 % base (|α|<1 => decays as n grows)
x_exp = A * (alpha.^n) .* u; % active only for n>=0
figure;
stem(n, x_exp, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title(['Exponential x[n] = A \cdot \alpha^n u[n],  A=',num2str(A),', \alpha=',num2str(alpha)]);
xlim([n_min n_max]);

%% 5) Signum Function sgn[n]
% sgn[n] = -1 (n<0), 0 (n=0), 1 (n>0) — MATLAB: sign(0)=0 automáticamente
sgn = sign(n);
figure;
stem(n, sgn, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title('Signum sgn[n]');
ylim([-1.2, 1.2]); xlim([n_min n_max]);

%% 6) Discrete-time sinc: y[n] = sin(ω_c n)/(π n), with y[0] = ω_c/π
% Nota: la «sinc» normalizada sin(π n)/(π n) en enteros vale 0 para n≠0.
% Para ver una forma no trivial en rejilla entera, usamos un corte ω_c ≠ π.
omega_c = 0.6*pi;                          % cutoff (rad/sample), 0<ω_c≤π
y_sinc = zeros(size(n));                   % preallocate
y_sinc(n==0) = omega_c/pi;                 % valor límite en n=0
idx = (n ~= 0);                            % evita 0/0
y_sinc(idx) = sin(omega_c*n(idx))./(pi*n(idx));

figure;
stem(n, y_sinc, 'filled', 'LineWidth', 1.5); grid on;
xlabel('n (samples)'); ylabel('Amplitude');
title(['Discrete-time sinc: y[n] = sin(\omega_c n)/(\pi n),  \omega_c=',num2str(omega_c,'%.2f')]);
xlim([n_min n_max]);