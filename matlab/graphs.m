% episodes = [10, 50, 100, 200, 500, 1000];
% cost_50 = [0.380, 0.360, 0.360, 0.332, 0.332, 0.332];
% cost_20 = [0.138, 0.114, 0.107, 0.107, 0.107, 0.100];
% cost_10 = [0.100, 0.081, 0.075, 0.062, 0.062, 0.062];
% 
% figure;
% plot(episodes, cost_50, '-o', 'DisplayName', '50 Deliveries');
% hold on;
% plot(episodes, cost_20, '-s', 'DisplayName', '20 Deliveries');
% plot(episodes, cost_10, '-^', 'DisplayName', '10 Deliveries');
% xlabel('Episodes');
% ylabel('Cost (1/Reward)');
% title('Cost Reduction Over Episodes');
% legend;
% grid on;
% hold off;
% 
% satisfaction_50 = [0.826, 0.866, 0.866, 0.892, 0.892, 0.892];
% satisfaction_20 = [1.820, 1.836, 1.860, 1.866, 1.866, 1.866];
% satisfaction_10 = [2.026, 2.241, 2.241, 2.241, 2.241, 2.241];
% 
% figure;
% plot(episodes, satisfaction_50, '-o', 'DisplayName', '50 Deliveries');
% hold on;
% plot(episodes, satisfaction_20, '-s', 'DisplayName', '20 Deliveries');
% plot(episodes, satisfaction_10, '-^', 'DisplayName', '10 Deliveries');
% xlabel('Episodes');
% ylabel('Customer Satisfaction Ratio');
% title('Customer Satisfaction Over Episodes');
% legend;
% grid on;
% hold off;
% 
% 
% 

% % Data for episodes and total wait times
% episodes = [10, 50, 100, 200, 500, 1000];
% 
% % Total wait times for each delivery scenario
% total_wait_50 = [31 + 16, 16 + 6, 16 + 6, 20 + 0, 20 + 0, 20 + 0];
% total_wait_20 = [15 + 10, 6 + 6, 10 + 0, 5 + 0, 5 + 0, 5 + 0];
% total_wait_10 = [10 + 0, 5 + 0, 7 + 2, 5 + 0, 5 + 0, 5 + 0];
% 
% % Plot total wait times for all delivery scenarios
% figure;
% plot(episodes, total_wait_50, '-o', 'DisplayName', '50 Deliveries');
% hold on;
% plot(episodes, total_wait_20, '-s', 'DisplayName', '20 Deliveries');
% plot(episodes, total_wait_10, '-^', 'DisplayName', '10 Deliveries');
% xlabel('Episodes');
% ylabel('Total Wait Time (s)');
% title('Total Wait Times Over Episodes');
% legend;
% grid on;
% hold off;
% 
% % MATLAB code for plotting number of drones used across scenarios
% available_drones = [50, 30, 20, 10, 5];
% drones_used_50 = [42, 28, 20, 10, 5];
% drones_used_20 = [16, 16, 15, 10, 5];
% drones_used_10 = [7, 7, 7, 6, 4];
% 
% figure;
% plot(available_drones, drones_used_50, '-o', 'DisplayName', '50 Deliveries');
% hold on;
% plot(available_drones, drones_used_20, '-s', 'DisplayName', '20 Deliveries');
% plot(available_drones, drones_used_10, '-^', 'DisplayName', '10 Deliveries');
% xlabel('Available Drones');
% ylabel('Number of Drones Used');
% title('Drone Usage on Availability');
% legend('Location', 'northwest'); % Places the legend outside the plot to the top right
% grid on;
% hold off;
% 


% Data from Tables
iterations = [10, 50, 100, 200, 500, 1000];

% Average Results
avg_time = [
    0.57, 5.06, 9.46, 18.62, 47.90, 50.65; % GA
    0.004, 0.045, 0.087, 0.168, 0.476, 0.279; % SA
    1.30, 4.96, 10.49, 20.67, 41.55, 31.64; % PSO
    0.04, 0.13, 0.26, 0.63, 0.87, 1.30  % RL
];
avg_distance = [
    46229.99, 36059.60, 32285.13, 29723.72, 27417.15, 26676.61; % GA
    60379.40, 52281.32, 46454.22, 41889.33, 32297.74, 26689.70; % SA
    54413.16, 52662.53, 51558.27, 50609.42, 49736.70, 48941.90; % PSO
    67233.75, 65285.99, 25439.83, 27182.88, 21319.89, 18162.06 % RL
];

% Confidence Intervals
time_ci = [
    0.04, 0.16, 0.11, 0.22, 0.54, 3.42; % GA
    0.0004, 0.0009, 0.0026, 0.0033, 0.0198, 0.0088; % SA
    0.12, 0.04, 0.22, 0.24, 4.27, 0.41; % PSO
    0.0015, 0.0030, 0.0038, 0.0128, 0.1184, 0.0998 % RL
];
distance_ci = [
    553.06, 440.39, 436.56, 361.15, 370.11, 301.65; % GA
    1055.61, 994.75, 922.33, 761.05, 577.77, 600.29; % SA
    562.60, 389.58, 425.13, 433.76, 324.26, 295.46; % PSO
    806.73, 1067.17, 645.90, 769.77, 540.16, 280.18 % RL
];

% Algorithms and Colors
algorithms = {'GA', 'SA', 'PSO', 'RL'};
colors = lines(4);

% Plot Time
figure;
hold on;
for i = 1:4
    % Plot Average Time
    plot(iterations, avg_time(i, :), 'LineWidth', 1.5, 'Color', colors(i, :), 'DisplayName', algorithms{i});
    % Plot Confidence Bounds
    plot(iterations, avg_time(i, :) + time_ci(i, :), '--', 'Color', colors(i, :), 'HandleVisibility', 'off');
    plot(iterations, avg_time(i, :) - time_ci(i, :), '--', 'Color', colors(i, :), 'HandleVisibility', 'off');
end
title('Average Time with Confidence Bounds');
xlabel('Iterations');
ylabel('Time (s)');
legend('show');
grid on;
hold off;

% Plot Distance
figure;
hold on;
for i = 1:4
    % Plot Average Distance
    plot(iterations, avg_distance(i, :), 'LineWidth', 1.5, 'Color', colors(i, :), 'DisplayName', algorithms{i});
    % Plot Confidence Bounds
    plot(iterations, avg_distance(i, :) + distance_ci(i, :), '--', 'Color', colors(i, :), 'HandleVisibility', 'off');
    plot(iterations, avg_distance(i, :) - distance_ci(i, :), '--', 'Color', colors(i, :), 'HandleVisibility', 'off');
end
title('Average Distance with Confidence Bounds');
xlabel('Iterations');
ylabel('Distance');
legend('show');
grid on;
hold off;


% % Data
% delivery_sizes = [3, 4, 5, 6, 7, 8, 9, 10];
% miqcp_times = [1.49, 3.74, 5.81, 9.52, 52.85, 1215.01, 2998.63, NaN];
% rl_times = [22.93, 24.82, 28.61, 30.27, 32.83, 35.34, 36.1, 37.44];
% 
% % Plot Time vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_times, '-o', 'DisplayName', 'MIQCP');
% hold on;
% plot(delivery_sizes, rl_times, '--s', 'DisplayName', 'RL');
% xlabel('Delivery Size');
% ylabel('Time (s)');
% title('Time vs Deliveries');
% legend;
% grid on;


% % Data
% miqcp_distances = [1524, 6066, 5835, 5889, 6767, 6777, 6865, NaN];
% rl_distances = [1524, 6127, 6004, 6088, 6923, 7044, 7112, 16967];
% 
% % Plot Distance vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_distances, '-o', 'DisplayName', 'MIQCP');
% hold on;
% plot(delivery_sizes, rl_distances, '--s', 'DisplayName', 'RL');
% xlabel('Delivery Size');
% ylabel('Distance (m)');
% title('Distance vs Deliveries');
% legend;
% grid on;


% Data
% miqcp_trucks = [0, 0, 0, 0, 0, 0, 0, NaN];
% miqcp_drones = [1, 2, 2, 2, 2, 2, 2, NaN];
% rl_trucks = [0, 0, 0, 0, 1, 1, 0, 0];
% rl_drones = [1, 2, 2, 2, 1, 1, 2, 2];
% 
% % Plot Vehicles Used vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_trucks, '-o', 'DisplayName', 'MIQCP Trucks');
% hold on;
% plot(delivery_sizes, miqcp_drones, '-o', 'DisplayName', 'MIQCP Drones');
% plot(delivery_sizes, rl_trucks, '--s', 'DisplayName', 'RL Trucks');
% plot(delivery_sizes, rl_drones, '--s', 'DisplayName', 'RL Drones');
% xlabel('Delivery Size');
% ylabel('Number of Vehicles Used');
% title('Vehicles Used vs Deliveries');
% legend;
% grid on;


% % Data
% miqcp_optimality_gap = [0, 0, 0, 0, 0, 0, 0, NaN];
% rl_optimality_gap = [0, 1, 2.81, 3.27, 2.25, 3.79, 3.47, NaN];
% 
% % Plot Optimality Gap vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_optimality_gap, '-o', 'DisplayName', 'MIQCP');
% hold on;
% plot(delivery_sizes, rl_optimality_gap, '--s', 'DisplayName', 'RL');
% xlabel('Delivery Size');
% ylabel('Optimality Gap (%)');
% title('Optimality Gap vs Deliveries');
% legend;
% grid on;


% USE THE BELOW FOR THE PLOTTING OF THE MIQCP COMPARISONS NOT THE ABOBE

% % Data
% delivery_sizes = [3, 4, 5, 6, 7, 8, 9];
% miqcp_times = [1.49, 3.74, 5.81, 9.52, 52.85, 1215.01, 2998.63];
% rl_times = [22.93, 24.82, 28.61, 30.27, 32.83, 35.34, 36.1];
% 
% % Plot Time vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_times, '-o', 'DisplayName', 'MIQCP', 'LineWidth', 1.5);
% hold on;
% plot(delivery_sizes, rl_times, '--s', 'DisplayName', 'RL', 'LineWidth', 1.5);
% xlabel('Delivery Size');
% ylabel('Time (s)');
% title('Time vs Deliveries');
% legend('Location', 'northwest');
% grid on;


% % Data
% miqcp_distances = [1524, 6066, 5835, 5889, 6767, 6777, 6865];
% rl_distances = [1524, 6127, 6004, 6088, 6923, 7044, 7112];
% 
% % Plot Distance vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_distances, '-o', 'DisplayName', 'MIQCP', 'LineWidth', 1.5);
% hold on;
% plot(delivery_sizes, rl_distances, '--s', 'DisplayName', 'RL', 'LineWidth', 1.5);
% xlabel('Delivery Size');
% ylabel('Distance (m)');
% title('Distance vs Deliveries');
% legend('Location', 'northwest');
% grid on;


% % Data
% delivery_sizes = [3, 4, 5, 6, 7, 8, 9];
% miqcp_trucks = [0, 0, 0, 0, 0, 0, 0];
% miqcp_drones = [1, 2, 2, 2, 2, 2, 2];
% rl_trucks = [0, 0, 0, 0, 1, 1, 0];
% rl_drones = [1, 2, 2, 2, 1, 1, 2];
% 
% % Plot Vehicles Used vs Deliveries (Line Plot)
% figure;
% plot(delivery_sizes, miqcp_trucks, '-o', 'DisplayName', 'MIQCP Trucks', 'LineWidth', 1.5);
% hold on;
% plot(delivery_sizes, miqcp_drones, '-o', 'DisplayName', 'MIQCP Drones', 'LineWidth', 1.5);
% plot(delivery_sizes, rl_trucks, '--s', 'DisplayName', 'RL Trucks', 'LineWidth', 1.5);
% plot(delivery_sizes, rl_drones, '--s', 'DisplayName', 'RL Drones', 'LineWidth', 1.5);
% xlabel('Delivery Size');
% ylabel('Number of Vehicles Used');
% title('Vehicles Used vs Deliveries');
% legend('Location', 'northwest');
% grid on;
% yticks(0:max([miqcp_drones, rl_drones])); % Ensure only integer values on y-axis



% % Data
% miqcp_optimality_gap = [0, 0, 0, 0, 0, 0, 0];
% rl_optimality_gap = [0, 1, 2.81, 3.27, 2.25, 3.79, 3.47];
% 
% % Plot Optimality Gap vs Deliveries
% figure;
% plot(delivery_sizes, miqcp_optimality_gap, '-o', 'DisplayName', 'MIQCP', 'LineWidth', 1.5);
% hold on;
% plot(delivery_sizes, rl_optimality_gap, '--s', 'DisplayName', 'RL', 'LineWidth', 1.5);
% xlabel('Delivery Size');
% ylabel('Optimality Gap (%)');
% title('Optimality Gap vs Deliveries');
% legend('Location', 'northwest');
% grid on;
