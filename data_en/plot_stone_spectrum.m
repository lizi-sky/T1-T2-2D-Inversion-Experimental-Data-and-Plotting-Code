function plot_stone_spectrum(sn_data, result_data, dle_data, up_data)

SN = sn_data.S;
label = result_data.result;
dle = dle_data.result;
up = up_data.result;

X = 1:size(SN, 2);
X = X * 0.14;
Y = (1:size(SN, 1))';

figure;
hold on;

y_offset = 1;

for i = 1:size(SN, 1)
    plot3(X, (i - 1) * y_offset * ones(1, size(SN, 2)), SN(i, :), 'LineWidth', 1);
end

xlabel('');
ylabel('');
zlabel('Amp');
zlim([-1,1]);
grid on;

xl = xlim;
yl = ylim;
zl = zlim;

x_center = mean(xl);
y_center = mean(yl);
z_base = zl(1);

text(x_center, yl(1)-12, z_base, 'Time (ms)', ...
     'FontSize', 16, 'FontWeight', 'bold', ...
     'HorizontalAlignment', 'center', ...
     'Rotation', -17);

text(xl(1)+280, y_center-5, z_base, 'Echos', ...
     'FontSize', 16, 'FontWeight', 'bold', ...
     'HorizontalAlignment', 'center', ...
     'Rotation', 20);


ax = gca;
ax.FontSize = 16;
ax.FontWeight = 'bold';
ax.LineWidth = 1;


view(3);
view(45, 30);
set(gcf, 'Renderer', 'painters');
x = logspace(-1, 3, 100);
y = logspace(-1, 3, 100);

figure;
contour(x, y, label,25, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
set(gca, 'Color', [1 1 1]);
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});

hold on;
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1.5);
t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

valid_idx10 = line10 >= min(y) & line10 <= max(y);
valid_idx5 = line5 >= min(y) & line5 <= max(y);

hLine3 = plot(t2_range(valid_idx10), line10(valid_idx10), 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range(valid_idx5), line5(valid_idx5), 'b--', 'LineWidth', 1.5);

xline(10^0.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);
xline(10^1.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);

legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square

ax = gca;
ax.FontSize = 16;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');


hold off;

figure;
contour(x, y, dle,25, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
set(gca, 'Color', [1 1 1]);
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});

hold on;
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1.5);
t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

valid_idx10 = line10 >= min(y) & line10 <= max(y);
valid_idx5 = line5 >= min(y) & line5 <= max(y);

hLine3 = plot(t2_range(valid_idx10), line10(valid_idx10), 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range(valid_idx5), line5(valid_idx5), 'b--', 'LineWidth', 1.5);

xline(10^0.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);
xline(10^1.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);

legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square

ax = gca;
ax.FontSize = 16;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');


hold off;

figure;
contour(x, y, up,25, 'LineWidth', 1.5);
set(gca, 'XScale', 'log', 'YScale', 'log');
set(gca, 'YDir', 'normal');
set(gca, 'Color', [1 1 1]);
xticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});
yticklabels({'10^{-1}', '10^{0}', '10^{1}', '10^{2}', '10^{3}'});

hold on;
hLine1 = plot([min(x), max(x)], [min(y), max(y)], 'k--', 'LineWidth', 1.5);
t2_range = logspace(log10(min(x)), log10(max(x)), 100);
line10 = 10 * t2_range;
line5 = 5 * t2_range;

valid_idx10 = line10 >= min(y) & line10 <= max(y);
valid_idx5 = line5 >= min(y) & line5 <= max(y);

hLine3 = plot(t2_range(valid_idx10), line10(valid_idx10), 'r--', 'LineWidth', 1.5);
hLine2 = plot(t2_range(valid_idx5), line5(valid_idx5), 'b--', 'LineWidth', 1.5);

xline(10^0.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);
xline(10^1.1, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);

legend([hLine1,hLine2,hLine3], {'T1/T2 = 1','T1/T2 = 5','T1/T2 = 10'}, 'Location', 'southeast', 'Box', 'off', 'FontSize', 14, 'FontWeight', 'bold');
axis square

ax = gca;
ax.FontSize = 16;
ax.FontWeight = 'bold';
ax.LineWidth = 1;

xlabel('T₂ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');
ylabel('T₁ (ms)', 'FontName', 'Times New Roman', 'FontSize', 24, 'Interpreter', 'none');


hold off;
