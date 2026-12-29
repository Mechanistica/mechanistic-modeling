
%% Mechanistica — SimBiology Environment Verification
%
% Model: Protein synthesis and degradation
% Purpose: Verify reaction-based modeling against
% an analytical solution.
%
% All parameter values are illustrative.
% Requires MATLAB and SimBiology.

clear;
clc;
close all;

%% 1. Environment information

fprintf('\nMechanistica — SimBiology Environment Verification\n');
fprintf('%s\n', repmat('=', 1, 60));

fprintf('MATLAB: %s\n', version);

info = ver('simbio');

assert(~isempty(info), ...
    'SimBiology is not installed.');

fprintf('SimBiology: %s (%s)\n', ...
    info.Version, info.Release);

%% 2. Model parameters

k_syn = 2.0;    % nM/h
k_deg = 0.2;    % 1/h
P0 = 0.0;       % nM

t = linspace(0, 30, 301)';

%% 3. Create SimBiology model

model = sbiomodel('Mechanistica Protein Turnover');

comp = addcompartment(model, 'Cell', 1);

comp.CapacityUnits = 'liter';

%% 4. Add species

protein = addspecies(comp, 'P', P0);

protein.InitialAmountUnits = 'nanomole/liter';

%% 5. Add parameters

p_syn = addparameter(model, 'k_syn', k_syn);

p_syn.ValueUnits = 'nanomole/liter/hour';

p_deg = addparameter(model, 'k_deg', k_deg);

p_deg.ValueUnits = '1/hour';

%% 6. Add synthesis reaction

r_syn = addreaction(model, 'null -> P');

r_syn.Name = 'Protein synthesis';

r_syn.ReactionRate = 'k_syn * Cell';

%% 7. Add degradation reaction

r_deg = addreaction(model, 'P -> null');

r_deg.Name = 'Protein degradation';

r_deg.ReactionRate = 'k_deg * P * Cell';

%% 8. Configure simulation

cs = getconfigset(model, 'active');

cs.TimeUnits = 'hour';
cs.StopTime = 30;
cs.SolverType = 'sundials';

cs.SolverOptions.RelativeTolerance = 1e-9;
cs.SolverOptions.AbsoluteTolerance = 1e-12;

cs.SolverOptions.AbsoluteToleranceScaling = false;

cs.SolverOptions.OutputTimes = t;

cs.CompileOptions.UnitConversion = true;
cs.CompileOptions.DimensionalAnalysis = true;

%% 9. Numerical simulation

simdata = sbiosimulate(model);

[t_numerical, P_numerical] = ...
    selectbyname(simdata, 'Cell.P');

%% 10. Analytical solution

P_ss = k_syn / k_deg;

P_analytical = ...
    P0 .* exp(-k_deg .* t_numerical) + ...
    P_ss .* (1 - exp(-k_deg .* t_numerical));

%% 11. Verification

max_error = max(abs(P_numerical - P_analytical));

fprintf('\nModel verification\n');
fprintf('%s\n', repmat('-', 1, 60));

fprintf('Solver: %s\n', cs.SolverType);
fprintf('Steady state: %.2f nM\n', P_ss);
fprintf('Maximum absolute error: %.3e nM\n', max_error);

assert(all(isfinite(P_numerical)), ...
    'Non-finite numerical solution.');

assert(all(P_numerical >= -1e-12), ...
    'Negative protein concentration.');

assert(max_error < 1e-6, ...
    'Numerical error exceeds acceptance threshold.');

fprintf('\nPASS: Numerical solution verified.\n');

%% 12. Visualization

figure('Color', 'w', ...
       'Name', 'Mechanistica SimBiology Verification');

plot(t_numerical, P_numerical, ...
    'LineWidth', 2, ...
    'DisplayName', 'SimBiology solution');

hold on;

plot(t_numerical, P_analytical, '--', ...
    'LineWidth', 1.5, ...
    'DisplayName', 'Analytical solution');

yline(P_ss, ':', ...
    'DisplayName', 'Steady state');

xlabel('Time (h)');
ylabel('Protein concentration (nM)');

title('Mechanistica — SimBiology Environment Verification');

legend('Location', 'southeast');

grid on;
box on;

hold off;
