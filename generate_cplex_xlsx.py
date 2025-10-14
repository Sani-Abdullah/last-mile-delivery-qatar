import openpyxl
import random
import math
import pickle
import string
from copy import deepcopy

data_name = 'deliveries-11'
with open(f'./{data_name}.pkl', "rb") as file:
    loaded_output = pickle.load(file)

random.seed(42)

# Prepare the required variables
NUMBER_OF_DRONES = 5
MAX_DRONE_DISTANCE = 5000 # meters
MAX_TRUCK_DISTANCE = 100000 # meters
DRONE_DISUSE_PENALTY = 40
DEPOT_LOCATION = deepcopy(loaded_output['points'][-1])
DELIVERY_POINTS = deepcopy(loaded_output['points'])
DISTANCE_MATRIX_TRUCK = deepcopy(loaded_output['matrix'])
NUMBER_OF_DELIVERY_POINTS = len(DELIVERY_POINTS)
CUSTOMER_TIME_WINDOWS = [random.randint(1, 5) for _ in DELIVERY_POINTS]


# Calculate DISTANCE_MATRIX_DRONES as Euclidean distance between points
def euclidean_distance(p1, p2):
    return math.sqrt((p1[0] - p2[0]) ** 2 + (p1[1] - p2[1]) ** 2)

DISTANCE_MATRIX_DRONES = {}
for i in DELIVERY_POINTS:
    DISTANCE_MATRIX_DRONES[i] = {}
    for j in DELIVERY_POINTS:
        DISTANCE_MATRIX_DRONES[i].update({j: euclidean_distance(i, j)})
        # DISTANCE_MATRIX_DRONES[i][j] = euclidean_distance(i, j)

def generate_excel_column_labels(n=1000):
    # Create a list for column labels
    labels = []
    # Loop to generate the required number of column labels
    for i in range(n):
        label = ''
        num = i
        while num >= 0:
            label = string.ascii_uppercase[num % 26] + label
            num = num // 26 - 1
        labels.append(label)
    return labels

# Create a new Excel workbook
wb = openpyxl.Workbook()
ws = wb.active
ws.title = "Deliveries"

# Populating DELIVERY_POINTS and CUSTOMER_TIME_WINDOWS
ws["A1"] = "DELIVERY_POINTS"
ws.append(['X', 'Y'])  # Column titles
for idx, point in enumerate(DELIVERY_POINTS, start=3):
    ws[f"A{idx}"] = point[0]
    ws[f"B{idx}"] = point[1]
wb.create_named_range('deliveries', ws, value=f"A3:B{2 + len(DELIVERY_POINTS)}")

ws["D2"] = "CUSTOMER_TIME_WINDOWS"
for idx, time_window in enumerate(CUSTOMER_TIME_WINDOWS, start=3):
    ws[f"D{idx}"] = time_window
wb.create_named_range('requested', ws, value=f"D3:D{2 + len(DELIVERY_POINTS)}")

# Populating additional details
ws["F2"] = "NUMBER_OF_DRONES"
ws["F3"] = NUMBER_OF_DRONES
wb.create_named_range('nDrones', ws, value=f"F3")

ws["F6"] = "MAX_DRONE_DISTANCE"
ws["F7"] = MAX_DRONE_DISTANCE
wb.create_named_range('maxDroneDistance', ws, value=f"F7")

ws["F10"] = "DRONE_DISUSE_PENALTY"
ws["F11"] = DRONE_DISUSE_PENALTY
wb.create_named_range('droneDisusePenalty', ws, value=f"F11")

ws["H2"] = "NUMBER_OF_DELIVERY_POINTS"
ws["H3"] = NUMBER_OF_DELIVERY_POINTS
wb.create_named_range('nDeliveries', ws, value=f"H3")

ws["H6"] = "MAX_TRUCK_DISTANCE"
ws["H7"] = MAX_TRUCK_DISTANCE
wb.create_named_range('maxTruckDistance', ws, value=f"H7")

ws["J2"] = "DEPOT_LOCATION"
# ws["J3"] = f"({DEPOT_LOCATION[0]}, {DEPOT_LOCATION[1]})"
ws["J3"] = "Last"
wb.create_named_range('depotLocation', ws, value=f"J3")

# Populating DISTANCE_MATRIX_TRUCK
ws["L2"] = "DISTANCE_MATRIX_TRUCK"
for row_idx, (key, val) in enumerate(DISTANCE_MATRIX_TRUCK.items(), start=3):
    for col_idx, (key, val) in enumerate(val.items(), start=12): # 12 = L
        ws.cell(row=row_idx, column=col_idx).value = val
wb.create_named_range('distancesTruck', ws, value=f"L3:{generate_excel_column_labels()[11 + len(DELIVERY_POINTS) - 1]}{2 + len(DELIVERY_POINTS)}") # 12 = L # No -1 because counting from 0

# Populating DISTANCE_MATRIX_DRONES
ws[f"L{2 + len(DELIVERY_POINTS) + 3}"] = "DISTANCE_MATRIX_DRONES"
for row_idx, (key, val) in enumerate(DISTANCE_MATRIX_DRONES.items(), start=2 + len(DELIVERY_POINTS) + 3 + 1):
    for col_idx, (key, val) in enumerate(val.items(), start=12):
        ws.cell(row=row_idx, column=col_idx).value = val
wb.create_named_range('distancesDrone', ws, value=f"L{2 + len(DELIVERY_POINTS) + 3 + 1}:{generate_excel_column_labels()[11 + len(DELIVERY_POINTS) - 1]}{2 + 2*len(DELIVERY_POINTS) + 3}")

# Save the modified file
wb.save(f"{data_name}.xlsx")
