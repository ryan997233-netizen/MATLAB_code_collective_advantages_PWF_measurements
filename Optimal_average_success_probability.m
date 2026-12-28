% Figure 1. Optimal average success probabilities with two copies
% and equal prior probabilities.

q = linspace(0, 1, 1001);
threshold = 1/5;

% Unrestricted and individual PWF measurements.
pUnrestricted = 1 - q.^2 / 2;
pIndividual   = 1 - (1 + q).^2 / 8;

% Collective PWF measurements.
% For q <= 1/5, the individual and collective optima coincide.
% For q > 1/5, use the expression from Corollary 1.
pCollective = pIndividual;
aboveThreshold = q > threshold;
pCollective(aboveThreshold) = (5 - 2*q(aboveThreshold).^2) / 6;

% Colors used in the manuscript.
individualBlue = [53, 92, 134] / 255;
collectiveRed  = [173, 74, 66] / 255;
gray = [0.5, 0.5, 0.5];

fig = figure('Color', 'white', 'Units', 'centimeters', ...
             'Position', [3, 3, 16, 10]);
ax = axes('Parent', fig);
hold(ax, 'on');

% Draw the wider blue line first so that it remains visible
% under the red line where the two curves coincide.
hUnrestricted = plot(ax, q, pUnrestricted, '--', ...
    'Color', gray, 'LineWidth', 2);
hIndividual = plot(ax, q, pIndividual, '-', ...
    'Color', individualBlue, 'LineWidth', 2);
hCollective = plot(ax, q, pCollective, '-', ...
    'Color', collectiveRed, 'LineWidth', 1.2);

xline(ax, threshold, ':', 'Color', gray, 'LineWidth', 0.8, ...
      'HandleVisibility', 'off');
text(ax, 0.222, 0.89, '$q=1/5$', 'Interpreter', 'latex', ...
     'FontSize', 10, 'HorizontalAlignment', 'left');

xlim(ax, [0, 1]);
ylim(ax, [0.49, 1.02]);
xticks(ax, 0:0.2:1);
yticks(ax, 0.5:0.1:1);
xlabel(ax, '$q$', 'Interpreter', 'latex');
ylabel(ax, 'Success probability');
set(ax, 'FontName', 'Times New Roman', 'FontSize', 12, ...
        'LineWidth', 0.55, 'Box', 'on');

legend(ax, [hUnrestricted, hIndividual, hCollective], ...
       {'Unrestricted measurement strategy', 'Individual PWF measurement strategy', 'Collective PWF measurement strategy'}, ...
       'Location', 'southwest', 'Box', 'off', 'FontSize', 10);

exportgraphics(fig, 'fig1_two_copy_success.pdf', ...
               'ContentType', 'vector', 'BackgroundColor', 'white');
           
exportgraphics(fig, 'fig1_two_copy_success.png', 'Resolution', 600);     