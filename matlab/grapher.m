episodes = [10, 50, 100, 200, 500, 1000];
cost_50 = [0.380, 0.360, 0.360, 0.332, 0.332, 0.332];
cost_20 = [0.138, 0.114, 0.107, 0.107, 0.107, 0.100];
cost_10 = [0.100, 0.081, 0.075, 0.062, 0.062, 0.062];

figure;
plot(episodes, cost_50, '-o', 'DisplayName', '50 Deliveries');
hold on;
plot(episodes, cost_20, '-s', 'DisplayName', '20 Deliveries');
plot(episodes, cost_10, '-^', 'DisplayName', '10 Deliveries');
xlabel('Episodes');
ylabel('Cost (1/Reward)');
title('Cost Reduction Over Episodes');
legend;
grid on;
hold off;
