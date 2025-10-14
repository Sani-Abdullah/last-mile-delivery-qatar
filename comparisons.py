import os
import pickle
import random
import numpy as np
import pandas as pd
import time
import scipy.stats as st
from copy import deepcopy
from datetime import datetime
from sa import simulated_annealing
from ga import genetic_algorithm
from pso import particle_swarm_optimization
from rl import q_learning_tsp, find_optimal_tour, route_distance

# Create results directory
results_dir = "results"
os.makedirs(results_dir, exist_ok=True)

with open('./deliveries-50.pkl', "rb") as file:
    loaded_output = pickle.load(file)


# Locations
DEPOT_LOCATION = deepcopy(loaded_output['points'][-1])
DELIVERY_POINTS = deepcopy(loaded_output['points'][:-1])
DISTANCE_MATRIX = deepcopy(loaded_output['matrix'])
CUSTOMER_TIME_WINDOWS = {
    customer: random.randint(1, 5) for customer in DELIVERY_POINTS
}


# Common settings
# cities = [(0, 0), (2, 3), (5, 4), (7, 8), (6, 2), (9, 7), (8, 1), (3, 5), (4, 9), (1, 6), 
#           (11, 4), (15, 7), (14, 12), (13, 3), (12, 6), (10, 10), (9, 14), (6, 13), (7, 16), 
#           (5, 15), (2, 12), (3, 14), (1, 9), (16, 9), (14, 8), (12, 14), (11, 17), (17, 5), 
#           (18, 12), (19, 9), (21, 7), (20, 4), (23, 9), (25, 6), (22, 15), (24, 13), 
#           (26, 10), (28, 12), (27, 4), (30, 6), (32, 9), (31, 13), (29, 15), (34, 7), 
#           (36, 10), (35, 14), (37, 8), (38, 5), (40, 12), (42, 7)]

cities = [DEPOT_LOCATION] + DELIVERY_POINTS + [DEPOT_LOCATION]

iteration_counts = [10, 50, 100, 200, 500, 1000]
n_runs = 50

# Confidence interval function
def confidence_interval(data, confidence=0.95):
    mean = np.mean(data)
    sem = st.sem(data)  # Standard error of the mean
    margin_of_error = sem * st.t.ppf((1 + confidence) / 2, len(data) - 1)
    return mean, margin_of_error

# To store results
results_avg = {
    "GA": {"time": [], "distance": []},
    "SA": {"time": [], "distance": []},
    "PSO": {"time": [], "distance": []},
    "RL": {"time": [], "distance": []}
}

results_ci = {
    "GA": {"time": [], "distance": []},
    "SA": {"time": [], "distance": []},
    "PSO": {"time": [], "distance": []},
    "RL": {"time": [], "distance": []}
}

for iterations in iteration_counts:
    for method in ["GA", "SA", "PSO", "RL"]:
        times = []
        distances = []

        for _ in range(n_runs):
            start_time = time.time()

            if method == "GA":
                best_route, best_distance, _ = genetic_algorithm(cities, pop_size=100, elite_size=40, mutation_rate=0.01, generations=iterations)
            elif method == "SA":
                _, best_distance = simulated_annealing(cities, initial_temp=1000, cooling_rate=0.995, max_iter=iterations)
            elif method == "PSO":
                _, best_distance = particle_swarm_optimization(cities, num_particles=30, max_iter=iterations, inertia=0.5, cognitive=2, social=2)
            elif method == "RL":
                q_table = q_learning_tsp(cities, episodes=iterations, alpha=0.1, gamma=0.9, epsilon=1.0, epsilon_decay=0.99)
                optimal_tour = find_optimal_tour(q_table, cities)
                best_distance = route_distance([cities[city] for city in optimal_tour])

            end_time = time.time()
            times.append(end_time - start_time)
            distances.append(best_distance)

        # Averages and confidence intervals
        mean_time, ci_time = confidence_interval(times)
        mean_distance, ci_distance = confidence_interval(distances)

        results_avg[method]["time"].append(mean_time)
        results_avg[method]["distance"].append(mean_distance)
        results_ci[method]["time"].append(ci_time)
        results_ci[method]["distance"].append(ci_distance)

# Convert to Pandas DataFrames
df_avg = pd.DataFrame({
    "Iterations": iteration_counts,
    **{f"{method}_time": results_avg[method]["time"] for method in results_avg},
    **{f"{method}_distance": results_avg[method]["distance"] for method in results_avg},
})

df_ci = pd.DataFrame({
    "Iterations": iteration_counts,
    **{f"{method}_time_ci": results_ci[method]["time"] for method in results_ci},
    **{f"{method}_distance_ci": results_ci[method]["distance"] for method in results_ci},
})

# Save DataFrames to files
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
df_avg_filename = f"{results_dir}/algorithm_averages_{n_runs}_{timestamp}.csv"
df_ci_filename = f"{results_dir}/algorithm_confidence_intervals_{n_runs}_{timestamp}.csv"

df_avg.to_csv(df_avg_filename, index=False)
df_ci.to_csv(df_ci_filename, index=False)

# Function to load and print results
def load_and_print_results(avg_file, ci_file):
    df_avg = pd.read_csv(avg_file)
    df_ci = pd.read_csv(ci_file)
    print("\nAverage Results:")
    print(df_avg)
    print("\nConfidence Intervals:")
    print(df_ci)

# Example usage
print(f"Saved average results to: {df_avg_filename}")
print(f"Saved confidence intervals to: {df_ci_filename}")

# Uncomment the following line to load and print the results
load_and_print_results(df_avg_filename, df_ci_filename)
