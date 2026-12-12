clc
clear;
close all;

SNR_values = [5, 10, 20, 30, 40, 50];
yMax_values = [120, 180, 250, 280, 280, 360];

for i = 1:length(SNR_values)
    snr = SNR_values(i);
    yMax = yMax_values(i);

    array1 = load(sprintf("./comparison_data/statistical_simulation/SNR=%d/relative_errors_Inv.mat", snr));
    array2 = load(sprintf("./comparison_data/statistical_simulation/SNR=%d/relative_errors_Dle.mat", snr));

    array1 = array1.relative_errors;
    array2 = array2.relative_errors;

    numBins = 20;
    allData = [array1(:); array2(:)];
    binEdges = linspace(min(allData), max(allData), numBins+1);

    figure;
    hold on;
    histogram(array1, 'BinEdges', binEdges, 'FaceColor', 'r', 'FaceAlpha', 0.5, 'DisplayName', 'CRGVT');
    histogram(array2, 'BinEdges', binEdges, 'FaceColor', 'b', 'FaceAlpha', 0.5, 'DisplayName', 'DLEMLR');
    hold off;

    ax = gca;
    ax.FontSize = 18;
    ax.FontWeight = 'bold';
    ax.LineWidth = 0.75;

    yMin = 0;
    yTicks = yMin:yMax;
    if length(yTicks) > 5
        yTicks = round(linspace(yMin, yMax, 5));
    end
    yticks(yTicks);

    legend('FontSize', 16, 'FontWeight', 'bold');
    title(sprintf('SNR=%d', snr), 'FontSize', 22, 'FontWeight', 'bold', 'Units', 'normalized');
    xlabel('Relative Error', 'FontSize', 16, 'FontWeight', 'bold');
    ylabel('Frequency Statistics', 'FontSize', 16, 'FontWeight', 'bold');
    ylim([yMin, yMax]);
    xlim([0, 2]);
    xticks(0:0.5:2);

    grid on;
end

x = [5,10,20,30,40,50];
y1 = [0.6117, 0.4372, 0.3097, 0.2556, 0.2492, 0.2401];
y2 = [0.6619, 0.4698, 0.3399, 0.2835, 0.2666, 0.2583];
color_CRGVT = [0.96,0.52,0.52];
color_DLEMLR = [0.58,0.52,0.94];

figure;
% plot(x, y1, '-o', 'LineWidth', 2);
% hold on;
% plot(x, y2, '-s', 'LineWidth', 2);
plot(x, y1, '-o', ...
    'Color', color_CRGVT, ...
    'LineWidth', 2, ...
    'MarkerFaceColor', color_CRGVT, ...
    'MarkerEdgeColor', color_CRGVT);
hold on;
plot(x, y2, '-s', ...
    'Color', color_DLEMLR, ...
    'LineWidth', 2, ...
    'MarkerFaceColor', color_DLEMLR, ...
    'MarkerEdgeColor', color_DLEMLR);

xticks(x);
xlim([min(x), max(x)]);
ylim([0.2,0.7]);

ax = gca;
ax.FontSize = 12;
ax.FontWeight = 'bold';
ax.LineWidth = 0.75;

legend('CRGVT', 'DLEMLR','FontSize', 10, 'FontWeight', 'bold');
xlabel('SNR', 'FontSize', 14, 'FontWeight', 'bold');
ylabel('Relative Error', 'FontSize', 14, 'FontWeight', 'bold');

grid on;
