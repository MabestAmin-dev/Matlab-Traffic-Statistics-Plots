clear
close all
load datatraffic.mat

% 2.1
total_traffic = sum(traffic, 2);

% 2.2
figure;
plot(years, traffic(:, 1), 'b*', years, traffic(:, 2), 'r--', ...
    years, traffic(:, 3), 'g--', years, total_traffic, 'k:x');
xlabel('Year');
ylabel('Data Traffic (Eb)');
title('Mobile Data Traffic Over the Years');
legend('2G/3G/4G', '5G', 'Fixed Wireless', 'Total Data Traffic');

% 2.3
figure;
bar(years, traffic);
xlabel('Year');
ylabel('Data Traffic (GB)');
title('Mobile Data Traffic Over the Years');
legend('2G/3G/4G', '5G', 'Fixed Wireless');

% 2.4
figure;
subplot(2, 1, 1);
bar(years, traffic(:, 1:3), 'grouped');
xlabel('Year');
ylabel('Data Traffic (GB)');
title('Grouped Bar Chart');
legend('2G/3G/4G', '5G', 'Fixed Wireless');

subplot(2, 1, 2);
bar(years, traffic(:, 1:3), 'stacked');
xlabel('Year');
ylabel('Data Traffic (GB)');
title('Stacked Bar Chart');
legend('2G/3G/4G', '5G', 'Fixed Wireless');

% 2.5
population = 8e9; % 8 billion people
scaled_traffic = traffic / population * 1e9; % Convert exabytes to gigabytes

% 2.6
% the average for 2G/3G/4G is around 10.5 GB while for 5G and Fixed Wireless is
% around 4 each
figure;
plot(years, scaled_traffic(:, 1), 'b', years, scaled_traffic(:, 2), 'r', years, scaled_traffic(:, 3), 'g');
xlabel('Year');
ylabel('Data Traffic per Person (GB)');
title('Mobile Data Traffic per Person Over the Years');
legend('2G/3G/4G', '5G', 'Fixed Wireless');

% 2.7
total_traffic = sum(traffic, 2);
figure;
plot(years, total_traffic, 'k');
xlabel('Year');
ylabel('Total Data Traffic (GB)');
title('Total Data Traffic Over the Years');
legend('Total Data Traffic');

% 2.8
savefig('traffic_plots.fig');
saveas(gcf, 'traffic_plots.jpg');
saveas(gcf, 'traffic_plots.png');
saveas(gcf, 'traffic_plots.pdf');
saveas(gcf, 'traffic_plots.eps');