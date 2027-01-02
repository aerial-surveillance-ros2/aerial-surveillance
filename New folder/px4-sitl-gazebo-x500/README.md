# PX4 SITL with Gazebo Harmonic – X500 Drone Simulation

## Project Overview
This project demonstrates a PX4 Software-in-the-Loop (SITL) simulation using Gazebo Harmonic. An X500 drone model was launched in Gazebo and connected to QGroundControl for monitoring and flight control.

## Tools and Environment
- Operating System: Ubuntu 24.04.5 LTS (WSL2 on Windows 11)
- PX4 Autopilot
- Gazebo Harmonic (Gazebo Sim 8.16.0)
- QGroundControl
- X500 drone model

## Simulation Procedure

1. Cloned the PX4 Autopilot repository with its submodules.
2. Installed the required PX4 dependencies and Gazebo Harmonic.
3. Built and launched the X500 SITL simulation using:

   ```bash
   cd ~/PX4-Autopilot
   PX4_SIM_SPEED_FACTOR=0.5 make px4_sitl gz_x500
   ```

4. Opened QGroundControl and established communication with the simulated vehicle.
5. Initiated a simulated takeoff and observed the drone maintaining a hover.

## Result
The X500 drone was successfully launched in Gazebo and monitored through QGroundControl. The vehicle reached approximately 10 ft and maintained a stable hover during the observed test.

## Evidence
The `PX4_QGroundControl_Takeoff_Hover.png` image shows the simulated drone and QGroundControl flight status.

## Note
The simulation was tested in the available Gazebo environment. The outdoor-world configuration should be verified separately before claiming that requirement as completed.

## Outdoor World Simulation

The PX4 SITL simulation was tested using Gazebo Harmonic with the X500 drone in the outdoor lawn world.

The drone was successfully spawned in the simulation. QGroundControl was used to initiate takeoff. The drone reached approximately 10 feet and maintained a stable hover.

## Additional Evide
nce

- Gazebo outdoor world screenshot
- QGroundControl takeoff and hover screenshot
- outdoor_world.sdf
