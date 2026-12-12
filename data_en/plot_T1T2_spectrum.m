function plot_T1T2_spectrum(label_data, result_data, up_data)

label = label_data.label;
result = result_data.result;
up = up_data.result;

up = up/max(up(:));

x = logspace(-1, 3, 100);
y = logspace(-1, 3, 100);

figure;
contour(x, y, label,12, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});

hold on;
t2_values = [1.3, 1.0, 107.2];
t1_values = [1.32, 15, 107.6];
plot(t2_values, t1_values, 'rx', 'MarkerSize', 10, 'LineWidth', 2.5);
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1);

t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

hLine3 = plot(t2_range, line10, 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range, line5, 'b--', 'LineWidth', 1.5);
ylim([min(y),max(y)]);

legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square
hold off;

ax = gca;
ax.FontSize = 18;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');

figure;
contour(x, y, result,12, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});

hold on;
t2_values = [1.3, 1.0, 107.2];
t1_values = [1.32, 15, 107.6];
plot(t2_values, t1_values, 'rx', 'MarkerSize', 10, 'LineWidth', 2.5);
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1);
t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

hLine3 = plot(t2_range, line10, 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range, line5, 'b--', 'LineWidth', 1.5);
ylim([min(y),max(y)]);

legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square
hold off;

ax = gca;
ax.FontSize = 18;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');

figure;
contour(x, y, up,12, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
hold on;
t2_values = [1.3, 1.0, 107.2];
t1_values = [1.32, 15, 107.6];
plot(t2_values, t1_values, 'rx', 'MarkerSize', 10, 'LineWidth', 2.5);
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1);  % plot diagonal
t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

valid_idx10 = line10 >= min(y) & line10 <= max(y);
valid_idx5 = line5 >= min(y) & line5 <= max(y);

hLine3 = plot(t2_range, line10, 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range, line5, 'b--', 'LineWidth', 1.5);
ylim([min(y),max(y)]);
legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square
hold off;

ax = gca;
ax.FontSize = 18;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 26, 'Interpreter', 'none');



label_x_projection = sum(label, 1);
result_x_projection = sum(result, 1);
up_x_projection = sum(up,1);
label_x_projection = label_x_projection/max(label_x_projection);
result_x_projection = result_x_projection/max(result_x_projection);
up_x_projection = up_x_projection/max(up_x_projection);

label_y_projection = sum(label, 2);  % y-projection of label
result_y_projection = sum(result, 2);  % y-projection of result
up_y_projection = sum(up,2);
label_y_projection = label_y_projection/max(label_y_projection);
result_y_projection = result_y_projection/max(result_y_projection);
up_y_projection = up_y_projection/max(up_y_projection);

figure('Position', [100, 100, 650, 550]);

subplot(2,1,1);
hold on;
plot(x, label_x_projection, 'r', 'DisplayName', 'Label','LineWidth',2);
plot(x, result_x_projection, 'k--', 'DisplayName', 'CRGVT','LineWidth',2);
plot(x, up_x_projection, '-.', 'DisplayName', 'MUPEN2D', 'LineWidth', 2, 'Color', [0.1, 0.3, 1]);
set(gca, 'XScale', 'log');
ylabel('Amp');

ax = gca;
ax.FontSize = 18;
ax.FontWeight = 'bold';
ax.LineWidth = 1;
xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 30, 'Interpreter', 'none');

legend show;
grid on;
lgd = legend;
set(lgd, 'FontSize', 16, ...
         'FontName', 'Times New Roman', ...
         'FontWeight', 'bold');


subplot(2,1,2);
hold on;
plot(y, label_y_projection, 'r', 'DisplayName', 'Label T1','LineWidth',2);
plot(y, result_y_projection, 'k--', 'DisplayName', 'CRGVT T1','LineWidth',2);
plot(y, up_y_projection, '-.', 'DisplayName', 'MUPEN2D T1', 'LineWidth', 2, 'Color', [0.1, 0.3, 1]);
set(gca, 'XScale', 'log');
ylabel('Amp');

ax = gca;
ax.FontSize = 18;
ax.FontWeight = 'bold';
ax.LineWidth = 1;
xlabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 30, 'Interpreter', 'none');

grid on;
