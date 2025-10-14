import traci
import traci.constants as tc
import random
import sumolib
import pickle

# Paths to SUMO configuration and network files
sumo_config = "C:/Users/Abdullahi Sani/Desktop/Acad/kfupm/4s5s/work/Sumo/data/grid/rand_grid.sumocfg"
sumo_network_file = "C:/Users/Abdullahi Sani/Desktop/Acad/kfupm/4s5s/work/Sumo/data/grid/rand_grid.net.xml"

# Load SUMO network
net = sumolib.net.readNet(sumo_network_file)

# Start TraCI without running the simulation
traci.start(["sumo", "-c", sumo_config])

# Function to get random points on the SUMO network
def get_random_points(n):
    random_points = []
    edges = net.getEdges()

    for _ in range(n):
        random_edge = random.choice(edges)
        edge_length = random_edge.getLength()
        edge_id = random_edge.getID()
        random_position = random.uniform(0, edge_length)

        # Get x, y coordinates
        x, y = traci.simulation.convert2D(edge_id, random_position)
        random_points.append((x, y))
    
    return random_points

# Function to compute a distance matrix
def get_distance_matrix(points):
    distance_matrix = {}

    for point1 in points:
        point1_road = traci.simulation.convertRoad(point1[0], point1[1])
        distance_matrix[point1] = {}

        for point2 in points:
            point2_road = traci.simulation.convertRoad(point2[0], point2[1])
            road_distance = traci.simulation.getDistanceRoad(
                point1_road[0], point1_road[1], 
                point2_road[0], point2_road[1], 
                isDriving=True
            )
            distance_matrix[point1][point2] = road_distance

    return distance_matrix

# Generate N delivery points
N = 50
random_points = get_random_points(N)

# Save full dataset (N=50)
full_distance_matrix = get_distance_matrix(random_points)
full_output = {'points': random_points, 'matrix': full_distance_matrix}

with open(f'deliveries-{N}.pkl', "wb") as file:
    pickle.dump(full_output, file)

print(f"Saved full dataset: deliveries-{N}.pkl")

# Slicing the points and saving corresponding distance matrices
slices = [3, 4, 5, 6, 7, 8, 9, 10, 11, 20]

for n in slices:
    sliced_points = random_points[:n]  # Select first n points
    sliced_distance_matrix = get_distance_matrix(sliced_points)

    output = {'points': sliced_points, 'matrix': sliced_distance_matrix}

    with open(f'deliveries-{n}.pkl', "wb") as file:
        pickle.dump(output, file)

    print(f"Saved subset: deliveries-{n}.pkl")

# Close TraCI
traci.close()
