# Last-Mile Delivery Optimization Using Reinforcement Learning and MINLP

This repository contains the full simulation, optimization, and reinforcement learning code for a hybrid truck-drone last-mile delivery system.  
The framework integrates Mixed-Integer Nonlinear Programming (MINLP), Reinforcement Learning (RL), and Metaheuristic Algorithms (GA, SA, PSO) to optimize delivery routes, travel time, and energy consumption under real-world constraints.

All experiments are implemented in Python, MATLAB, and IBM ILOG CPLEX, with optional traffic and routing data generated from the SUMO (Simulation of Urban Mobility) environment.

---

## Directory Structure

```
last-mile-delivery-qatar/
├── cplex/
│   ├── tdr-lmd/
│   │   ├── data/
│   │   ├── grid/
│   │   ├── scenarios/
│   │   ├── tdr-lmd.dat
│   │   ├── tdr-lmd.mod
│   │   └── .oplproject
│   └── .project
│
├── matlab/
│   ├── figures/
│   │   ├── 01-cost.png
│   │   ├── 02-satisfaction.png
│   │   ├── 03-wait_times.png
│   │   ├── 04-drone_usage.png
│   │   ├── comparisons_distance.png
│   │   └── comparisons_time.png
│   ├── grapher.m
│   └── graphs.m
│
├── config.py
├── rl_code.ipynb
├── generate_cplex_xlsx.py
├── generate_delivery_points.py
├── delivery_summary_by_agent.csv
├── itinerary.csv
├── LICENSE
├── documentation.pdf
└── requirements.txt
```

---

## Installation

### 1. Clone the Repository
```bash
git clone https://github.com/username/last-mile-delivery-qatar.git
cd last-mile-delivery-qatar
```

### 2. Install Python Requirements
```bash
pip install -r requirements.txt
```

### 3. Additional Tools
- **IBM ILOG CPLEX Optimization Studio** (for solving MINLP models)
- **MATLAB** (for generating and visualizing figures)
- **SUMO (Simulation of Urban Mobility)** for realistic delivery data generation

---

## Hardware Configuration

Experiments were conducted on the following system:

| Component | Specification |
|------------|---------------|
| Processor | Intel Core i7 (4th Gen, 3.40 GHz, 8 cores) |
| Memory (RAM) | 32 GB DDR4 |
| GPU | NVIDIA GPU with 6 GB dedicated memory |
| OS | Ubuntu 22.04 LTS (64-bit) |
| Software | Python 3.11, TensorFlow 2.15, SUMO 1.19.0, IBM ILOG CPLEX |

---

## Running the Experiments

### 1. Running the CPLEX Model (MINLP)

**Modify Scenario**
- Edit `tdr-lmd.dat` to set the number of deliveries.  
- Open `tdr-lmd.mod` in IBM CPLEX Optimization Studio.  
- Run the model to obtain optimal truck and drone routes.

**Result Export**
- Outputs are stored as `.txt` files in `/data/`, containing travel time, total distance, lateness, and path matrices.

---

### 2. Running the Reinforcement Learning (RL) Model

**Modify Scenario**
- Open `rl_code.ipynb` and change the parameter:
  ```python
  DELIVERY_SIZE = 3  # or 5, 7, etc.
  ```

**Run the Model**
- Execute all notebook cells.  
- The agent trains on delivery episodes and converges to an optimal routing policy.

**Outputs**
- Printed summaries include total travel time, distance, and lateness.
- Figures are saved to `matlab/figures/`.

---

### 3. Running Metaheuristic Algorithms (GA, SA, PSO)

**Entry Point:** `comparisons.py`

**Configuration**
- Open the script and adjust:
  ```python
  ITERATION_COUNTS = [10, 50, 100, 200, 500, 1000]
  NUMBER_OF_RUNS = 5
  ```

**Execution**
```bash
python comparisons.py
```

**Output**
- Performance metrics saved as `.csv` files.  
<!-- - Plots generated via `plotter.py`:
  - Computation time vs. iterations  
  - Travel time, distance, and lateness  
  - 95% confidence intervals over multiple runs   -->

---

## Figures

Below are selected figures from the simulation results.

| Cost Reduction | Customer Satisfaction |
|:---------------:|:--------------------:|
| ![Cost Reduction](./matlab/figures/01-cost.png) | ![Satisfaction](./matlab/figures/02-satisfaction.png) |

| Waiting Times | Drone Usage |
|:--------------:|:------------:|
| ![Wait Times](./matlab/figures/03-wait_times.png) | ![Drone Usage](./matlab/figures/04-drone_usage.png) |

| Comparison: Distance | Comparison: Time |
|:---------------------:|:----------------:|
| ![Distance](./matlab/figures/comparisons_distance.png) | ![Time](./matlab/figures/comparisons_time.png) |

---

## Documentation

For complete instructions on modifying, running, and exporting results, refer to the included  
[`documentation.pdf`](./documentation.pdf).  
It describes workflows for:
- MINLP model setup in CPLEX  
- RL training and convergence  
- Metaheuristic model execution and plotting  

---

<!-- ## Citation

If you use this repository in your research, please cite:

```
Author Name (Year). "Hybrid Reinforcement Learning and MINLP Framework for Last-Mile Delivery Optimization." Hamad Bin Khalifa University, Doha, Qatar.
```

--- -->

## License

This project is distributed under the **MIT License**.  
See the [LICENSE](./LICENSE) file for details.
