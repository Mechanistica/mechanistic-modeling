
%% Mechanistica — MATLAB Environment Verification
%
% Model: Protein synthesis and degradation
% Purpose: Verify numerical integration against an analytical solution.
%
% All parameter values are illustrative.
% No additional toolboxes are required.

clear;
clc;
close all;

%% 1. Environment information

fprintf('\nMechanistica — MATLAB Environment Verification\n');
fprintf('%s\n', repmat('=', 1, 60));

fprintf('MATLAB: %s\n', version);
fprintf('Release: %s\n', version('-release'));
fprintf('Architecture: %s\n', computer('arch'));

%% 2. Model parameters

k_syn = 2.0;    % nM/h
k_deg = 0.2;    % 1/h
P0 = 0.0;       % nM

t = linspace(0, 30, 301)';  % h

%% 3. Mathematical model

model = @(t, P) k_syn - k_deg .* P;

%% 4. Numerical solution

options = odeset( ...
    'RelTol', 1e-9, ...
    'AbsTol', 1e-12);

[t_numerical, P_numerical] = ode45( ...
    model, t, P0, options);

%% 5. Analytical solution

P_ss = k_syn / k_deg;

P_analytical = ...
    P0 .* exp(-k_deg .* t_numerical) + ...
    P_ss .* (1 - exp(-k_deg .* t_numerical));

%% 6. Verification

max_error = max(abs(P_numerical - P_analytical));

fprintf('\nModel verification\n');
fprintf('%s\n', repmat('-', 1, 60));

fprintf('Steady state: %.2f nM\n', P_ss);
fprintf('Maximum absolute error: %.3e nM\n', max_error);

assert(all(isfinite(P_numerical)), ...
    'Non-finite numerical solution.');

assert(all(P_numerical >= -1e-12), ...
    'Negative protein concentration.');

assert(max_error < 1e-6, ...
    'Numerical error exceeds acceptance threshold.');

fprintf('\nPASS: Numerical solution verified.\n');

%% 7. Visualization

figure('Color', 'w', ...
       'Name', 'Mechanistica Environment Verification');

plot(t_numerical, P_numerical, ...
    'LineWidth', 2, ...
    'DisplayName', 'Numerical solution');

hold on;

plot(t_numerical, P_analytical, '--', ...
    'LineWidth', 1.5, ...
    'DisplayName', 'Analytical solution');

yline(P_ss, ':', ...
    'DisplayName', 'Steady state');

xlabel('Time (h)');
ylabel('Protein concentration (nM)');

title('Mechanistica — MATLAB Environment Verification');

legend('Location', 'southeast');

grid on;
box on;

hold off;
