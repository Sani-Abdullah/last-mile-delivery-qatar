/*********************************************
 * OPL 22.1.0.0 Model
 * Author: Abdullahi Sani
 * Creation Date: May 16, 2025 at 2:24:47 PM
 *********************************************/


int nDeliveries = ...;
int nDrones = ...;
int depotLocation = 1;

int nnDrones = 0;

range deliveries = 1..nDeliveries;
range drones = 1..nnDrones;

float PHI = 1;
float PSI = 1;
float OMEGA = nnDrones + 1;
//float OMEGA = 1000;

float TRUCK_VELOCITY = 15;
float DRONE_VELOCITY = 25;
float MAX_TRUCK_DISTANCE = 100000;
float MAX_DRONE_DISTANCE = 5000;

float trafficTimeTruck[deliveries][deliveries];
// float timeTruck[deliveries][deliveries] = ...;
//float distTruck[deliveries][deliveries] = ...;
float timeDrone[deliveries][deliveries] = ...;



float distDrone[deliveries][deliveries] = ...;


float traffic[deliveries][deliveries] = [
  [0,   1.0, 1.0, 1.0, 1.0],
  [1.0, 0,   1.0, 1.0, 1.0],
  [1.0, 1.0, 0,   1.0, 1.0],
  [1.0, 1.0, 1.0, 0,   1.0],
  [1.0, 1.0, 1.0, 1.0, 0]
];


//execute {
//  for (var i in deliveries) {
//    for (var j in deliveries) {
//      trafficTimeTruck[i][j] = timeTruck[i][j] * traffic[i][j];
//    }
//  }
//}


//int requested[deliveries] = ...;

int requested[deliveries] = [300, 200, 500, 60, 150];
//, 151, 200]; // Gotten from cell 3 in ../../results.ipynb (seed 114 is important) 

dvar boolean x[deliveries][deliveries];
dvar boolean y[drones][deliveries][deliveries];
dvar int+ g[deliveries];
dvar int+ h[drones][deliveries];
dvar float+ T[deliveries];
dvar float+ epsilon[deliveries];

// === Auxiliary Variables ===
dvar boolean z[drones][deliveries][deliveries];
dvar float+ arrivalTruck[deliveries][deliveries];
dvar float+ arrivalDrone[drones][deliveries][deliveries];

float M = 10000;
float servingTime = 30;

float timeTruck[deliveries][deliveries] = [
  [0,   12,  12,  12,  12],
  [12,   0,  12,  12,  12],
  [12,  12,  0,   12,  12],
  [12,  12,  12,   0,  12],
  [12,  12, 12,  12,   0]
];

float distTruck[deliveries][deliveries] = [
  [0,   100, 150, 200, 250],
  [100, 0,   120, 180, 220],
  [150, 120, 0,   80,  140],
  [200, 180, 80,  0,   100],
  [250, 220, 140, 100, 0]
];

// === Objective ===
minimize
  PHI * (
    sum(i in deliveries, j in deliveries) 
    timeTruck[i][j] * x[i][j] +
    sum(n in drones, k in deliveries, l in deliveries)
      timeDrone[k][l] * y[n][k][l] * (1 - x[k][l])
  )
  +
  PSI * (
    sum(i in deliveries, j in deliveries) distTruck[i][j] * x[i][j] +
    sum(n in drones, k in deliveries, l in deliveries)
      distDrone[k][l] * y[n][k][l] * (1 - x[k][l])
  )
  +
  OMEGA * sum(v in deliveries) epsilon[v];

// === Constraints ===
subject to {
  // Distance constraints
  sum(i in deliveries, j in deliveries)
     distTruck[i][j] * x[i][j] <= MAX_TRUCK_DISTANCE;

  forall(n in drones)
    sum(k in deliveries, l in deliveries)
      distDrone[k][l] * y[n][k][l] * (1 - x[k][l]) <= MAX_DRONE_DISTANCE;

  // Linearize z[n][u][v] = y[n][u][v] * (1 - x[u][v])
  forall(n in drones, u in deliveries, v in deliveries: u != v) {
    z[n][u][v] <= y[n][u][v];
    z[n][u][v] <= 1 - x[u][v];
    z[n][u][v] >= y[n][u][v] - x[u][v];
  }

  // Arrival truck time
  forall(u in deliveries, v in deliveries: u != v) {
//    arrivalTruck[u][v] <= T[u] + timeTruck[u][v] + servingTime + M * (1 - x[u][v]);
//    arrivalTruck[u][v] >= T[u] + timeTruck[u][v] + servingTime - M * (1 - x[u][v]);

// Use the below when considering traffic matrix (Use one of them)
	arrivalTruck[u][v] <= T[u] + trafficTimeTruck[u][v] + servingTime + M * (1 - x[u][v]);
    arrivalTruck[u][v] >= T[u] + trafficTimeTruck[u][v] + servingTime - M * (1 - x[u][v]);
    
    
    arrivalTruck[u][v] <= M * x[u][v];
  }

  // Arrival drone time
  forall(n in drones, u in deliveries, v in deliveries: u != v) {
    arrivalDrone[n][u][v] <= T[u] + timeDrone[u][v] + servingTime + M * (1 - z[n][u][v]);
    arrivalDrone[n][u][v] >= T[u] + timeDrone[u][v] + servingTime - M * (1 - z[n][u][v]);
    arrivalDrone[n][u][v] <= M * z[n][u][v];
  }

  // Final time propagation
  forall(v in deliveries: v != depotLocation)
    T[v] >= 
      sum(u in deliveries: u != v) arrivalTruck[u][v] +
      sum(n in drones, u in deliveries: u != v) arrivalDrone[n][u][v];

  // Time window compliance
  forall(v in deliveries)
    T[v] <= requested[v] + epsilon[v];

  // Service coverage
  forall(q in deliveries)
    sum(i in deliveries) x[i][q] +
    sum(n in drones, k in deliveries) y[n][k][q] >= 1;

//  // No self-loops
  forall(q in deliveries: q != depotLocation) {
    x[q][q] == 0;
    forall(n in drones)
      y[n][q][q] == 0;
  }
  
  

//   No back-and-forth 
//  forall(u in deliveries, v in deliveries: u == depotLocation && u != v) {
//    x[u][v] + x[v][u] <= 1;
//    forall(n in drones)
//      y[n][u][v] + y[n][v][u] <= 1;
//  }



  // Start/end depot constraints
  sum(j in deliveries) x[depotLocation][j] == 1;
  sum(i in deliveries) x[i][depotLocation] == 1;
  forall(n in drones) {
    sum(l in deliveries) y[n][depotLocation][l] == 1;
    sum(k in deliveries) y[n][k][depotLocation] == 1;
  }
  

  // Flow conservation
  forall(q in deliveries) {
    sum(i in deliveries) x[i][q] == sum(j in deliveries) x[q][j];
    forall(n in drones)
      sum(k in deliveries) y[n][k][q] == sum(l in deliveries) y[n][q][l];
  }

  // Max one arc per node
  forall(i in deliveries)
    sum(j in deliveries) x[i][j] <= 1;
  forall(n in drones, k in deliveries)
    sum(l in deliveries) y[n][k][l] <= 1;
//
  // Drone arc conflict
  forall(i in deliveries, j in deliveries: i != j)
    sum(n in drones) y[n][i][j] * (1 - x[i][j]) <= 1;

  // Depot stay logic
  (x[depotLocation][depotLocation] == 1) => 
    (sum(i in deliveries, j in deliveries: i != 1 && j != 1) x[i][j] == 0); // truck chose to stay at depot so it can't go anywhere else
    
  forall(n in drones)
    (y[n][depotLocation][depotLocation] == 1) => 
        (sum(k in deliveries, l in deliveries: k != 1 && l != 1) y[n][k][l] == 0); // drones that choose to stay at the depot can't go anywhere else


  // Subtour elimination
  forall(i in deliveries, j in deliveries: i != depotLocation && j != depotLocation && i != j)
    g[i] - g[j] + nDeliveries * x[i][j] <= nDeliveries - 1;

  forall(n in drones, k in deliveries, l in deliveries: k != depotLocation && l != depotLocation && k != l)
    h[n][k] - h[n][l] + nDeliveries * y[n][k][l] <= nDeliveries - 1;
}




 