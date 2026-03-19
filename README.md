# 2DoF Planar Robot Manipulator Control in MATLAB

This repository contains a MATLAB implementation of modeling, trajectory planning, simulation, and decentralized PD control for a **2DoF planar robot manipulator** with two revolute joints. The project analyzes the robot motion through three predefined points using two different trajectory-generation strategies and evaluates the effect of an external disturbance force applied at the end effector.

## Project Overview

The robot consists of two links of equal length and mass, moving in a plane. The task is divided into two motion segments:

- **A → B:** smooth motion generated using a **third-order polynomial trajectory**
- **B → C:** motion generated using a **point-to-point (PTP)** reference change

The project includes:

- forward kinematics
- inverse kinematics
- Jacobian computation
- robot dynamic model based on the **Lagrangian formulation**
- decentralized **PD control** with feedforward and feedback terms
- numerical integration of the nonlinear robot dynamics
- simulation of external force disturbance acting on the end effector

The results show that the manipulator tracks the reference trajectory accurately during the smooth polynomial segment, while the PTP segment produces significant tracking difficulties, velocity peaks, and large control torque demands.

## Main Objectives

The purpose of this project is to:

- model a 2DoF robot manipulator in joint space
- generate reference trajectories between predefined points
- implement decentralized control for each joint
- simulate robot dynamics in MATLAB
- compare smooth and abrupt reference planning strategies
- analyze the influence of an external disturbance force during motion

## Methods Used

### 1. Trajectory Planning
Two trajectory strategies are implemented:

- **Cubic polynomial interpolation** for the A-B segment
- **Point-to-point reference step** for the B-C segment

This allows comparison between a dynamically smooth reference and an abrupt position command.

### 2. Kinematics
The repository includes both:

- **inverse kinematics**, for converting Cartesian target points into joint coordinates
- **forward kinematics**, for computing end-effector position and velocity from joint variables

### 3. Jacobian Matrix
The Jacobian matrix is used to relate joint velocities to end-effector velocities and to incorporate the effect of external Cartesian forces into the joint-space dynamics.

### 4. Dynamic Model
The robot dynamics are modeled in the standard form:

\[
\tau = H(q)\ddot{q} + C(q,\dot{q})\dot{q} + G(q)
\]

where:

- \(H(q)\) is the inertia matrix
- \(C(q,\dot{q})\dot{q}\) contains Coriolis and centrifugal effects
- \(G(q)\) is the gravity vector
- \(\tau\) is the vector of joint torques

### 5. Decentralized PD Control
Each joint is controlled independently using a decentralized PD structure with:

- **feedforward compensation**
- **feedback correction**

This provides a simple but effective control architecture for trajectory tracking.

### 6. Numerical Simulation
The nonlinear model is integrated numerically in MATLAB using `ode45`, while the controller updates the torque commands at each simulation step.

## Disturbance Analysis

During a selected time interval, an external force is applied along the x-axis of the end effector. This allows evaluation of the controller robustness and the manipulator response under disturbance conditions.

## Results Summary

The simulation demonstrates two clearly different behaviors:

- During the **A-B segment**, the robot tracks the smooth cubic reference very well
- During the **B-C segment**, the point-to-point reference causes abrupt changes, resulting in:
  - poor tracking quality
  - unrealistically high joint velocities
  - large actuator torque demands

This confirms that smooth trajectory generation is much more suitable for realistic robotic systems than abrupt reference commands.

## Repository Structure

```text
.
├── controller.m
├── forward_kinematics.m
├── int_2DoF.m
├── interpolation_ab.m
├── inverse_kinematics.m
├── main.m
├── matrix_dyn.m
├── matrix_kin.m
├── PD_parameters.m
├── plotting.m
├── trajectory_ab.m
├── trajectory_bc.m
└── write_in_memory.m# Robotics-and-Automation-Matlab-Simulation
Simulation and decentralized PD control of a 2DoF planar robot manipulator with trajectory planning, kinematics, dynamics, and disturbance force analysis in MATLAB.
