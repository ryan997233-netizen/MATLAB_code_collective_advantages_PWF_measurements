% Figure 2. Optimal error exponents for unrestricted, individual PWF,
% and collective PWF measurement strategies.

q = linspace(0, 1, 1001);
lowerThreshold = 1/5;
upperThreshold = 1/2;

% Unrestricted and individual PWF measurements.
% At q = 0, unrestricted measurements distinguish the states perfectly,
% so the unrestricted error exponent is infinite.
xiUnrestricted = inf(size(q));
positiveQ = q > 0;
xiUnrestricted(positiveQ) = -log2(q(positiveQ));
xiIndividual = log2(2 ./ (1 + q));

% Collective PWF measurements.
% For q <= 1/5, the individual and collective exponents coincide.
% For 1/5 < q < 1/2, use the middle branch of Theorem 4.
% For q >= 1/2, the collective and unrestricted exponents coincide.
xiCollective = xiIndividual;
betweenThresholds = (q > lowerThreshold) & (q < upperThreshold);
xiCollective(betweenThresholds) = log2(3 ./ (2 - q(betweenThresholds)));
atOrAboveUpperThreshold = q >= upperThreshold;
xiCollective(atOrAboveUpperThreshold) = xiUnrestricted(atOrAboveUpperThreshold);

% Colors used in the manuscript.
individualBlue = [53, 92, 134] / 255;
collectiveRed  = [173, 74, 66] / 255;
gray = [0.5, 0.5, 0.5];

fig = figure('Color', 'white', 'Units', 'centimeters', ...
             'Position', [3, 3, 16, 10]);
ax = axes('Parent', fig);
hold(ax, 'on');

% Draw the wider gray and blue lines first so that they remain visible
% under the red line where the corresponding exponents coincide.
hUnrestricted = plot(ax, q(positiveQ), xiUnrestricted(positiveQ), '--', ...
    'Color', gray, 'LineWidth', 2);
hIndividual = plot(ax, q, xiIndividual, '-', ...
    'Color', individualBlue, 'LineWidth', 2);
hCollective = plot(ax, q, xiCollective, '-', ...
    'Color', collectiveRed, 'LineWidth', 1.2);

xline(ax, lowerThreshold, ':', 'Color', gray, 'LineWidth', 0.8, ...
      'HandleVisibility', 'off');
text(ax, 0.222, 0.20, '$q=1/5$', 'Interpreter', 'latex', ...
     'FontSize', 10, 'HorizontalAlignment', 'left');

xline(ax, upperThreshold, ':', 'Color', gray, 'LineWidth', 0.8, ...
      'HandleVisibility', 'off');
text(ax, 0.522, 0.20, '$q=1/2$', 'Interpreter', 'latex', ...
     'FontSize', 10, 'HorizontalAlignment', 'left');

xlim(ax, [0, 1]);
ylim(ax, [0, 1.62]);
xticks(ax, 0:0.2:1);
yticks(ax, 0:0.25:1.5);
xlabel(ax, '$q$', 'Interpreter', 'latex');
ylabel(ax, 'The optimal error exponent per copy');
set(ax, 'FontName', 'Times New Roman', 'FontSize', 12, ...
        'LineWidth', 0.55, 'Box', 'on');

legend(ax, [hUnrestricted, hIndividual, hCollective], ...
       {'Unrestricted measurement strategy', ...
        'Individual PWF measurement strategy', ...
        'Collective PWF measurement strategy'}, ...
       'Location', 'northeast', 'Box', 'off', 'FontSize', 10);

exportgraphics(fig, 'fig2_error_exponents.pdf', ...
               'ContentType', 'vector', 'BackgroundColor', 'white');

exportgraphics(fig, 'fig2_error_exponents.png', 'Resolution', 600);