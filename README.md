# Solitons in Topological Lattice Models 

We study the Su-Schrieffer-Heeger model in its topological insulator phase. As a generalisation of the Discrete Nonlinear Schrödinger Equation, we consider a tight-binding approximation of the SSH model and add a nonlinear interaction term. This repository contains the code to compute and plot the band structure of the SSH model, find its edge states, and then look for solitons (localised solutions). 


## Repository Structure
- **SSH Model/parameters.m**: Code to set the intra-cell hopping v, inter-cell hopping w, no. lattice sites N, and nonlinear interaction strength U.
- **SSH Model/SSH_band_structure.m**: Code to plot the bandstructure of the SSH model.
- **SSH Model/SSH_edge_states.m**: Code to find the edge states of the SSH model and produce a plot to show that they are localised at the edges.
- **SSH Model/SSH_Newton.m**: Code to find solitons in the model (with the interaction term) using a Newton-Raphson method. 

## How to use this repository:
1. Set parameters in parameters.m.
2. Run the rest of the code. For SSH_Newton.m, uncomment one initial x0 and one intial mu that have matching labels (I+,I-,II+,II-) depending on size and sign of U (see comments for further details).
