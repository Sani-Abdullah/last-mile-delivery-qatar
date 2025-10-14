import traci
import traci.constants as tc
import random
import sumolib
import pickle

# Path to SUMO configuration file (.sumocfg)
# sumo_config = "./data/grid/rand_grid.sumocfg"
# sumo_network_file = "./data/grid/rand_grid.net.xml"
sumo_config = "C:/Users/Abdullahi Sani/Desktop/Acad/kfupm/4s5s/work/Sumo/data/grid/rand_grid.sumocfg"
sumo_network_file = "C:/Users/Abdullahi Sani/Desktop/Acad/kfupm/4s5s/work/Sumo/data/grid/rand_grid.net.xml"

net = sumolib.net.readNet(sumo_network_file)

# Start TraCI without running the simulation
traci.start(["sumo", "-c", sumo_config])

# Function to get random points on the SUMO network
def get_random_points(n):
    random_points = []
    edges = net.getEdges()

    for _ in range(n):
        random_edge = random.choice(edges)
        
        # Get the length of the edge to choose a random position along it
        edge_length = random_edge.getLength()
        edge_id = random_edge.getID()
        
        # Choose a random position along the edge
        random_position = random.uniform(0, edge_length)
        
        # Get the x, y coordinates of the point on the edge
        x, y = traci.simulation.convert2D(edge_id, random_position)
        random_points.append((x, y))
    
    return random_points

# Function to compute a distance matrix without defaultdict and lambda
def get_distance_matrix(points):
    distance_matrix = {}  # Use a regular dictionary

    for point1 in points:
        point1_road = traci.simulation.convertRoad(point1[0], point1[1])
        distance_matrix[point1] = {}  # Initialize a dictionary for each point1

        for point2 in points:
            point2_road = traci.simulation.convertRoad(point2[0], point2[1])
            road_distance = traci.simulation.getDistanceRoad(point1_road[0], point1_road[1], point2_road[0], point2_road[1], isDriving=True)
            distance_matrix[point1][point2] = road_distance

    return distance_matrix

n = 11  # number of random points you want
random_points = get_random_points(n)
distance_matrix = get_distance_matrix(random_points)
print(random_points)
print(distance_matrix)
output = {
    'points': random_points,
    'matrix': distance_matrix
}

# Serialize output to a file
with open(f'deliveries-{n}.pkl', "wb") as file:
    pickle.dump(output, file)


# Close TraCI
traci.close()
