# Traffic Light Control System - Verilog HDL Project

## 🎯 Project Overview
This is a complete **Digital Design Project** implementing a smart traffic light control system for two roads (A and B) using **Finite State Machine (FSM)** and a **7.5-second timer**.

**Road A has priority** — it stays green until traffic is detected on Road B.

## 📋 Features
- 4-State FSM controller
- 7.5 second amber light timer (nested down counter)
- Priority-based traffic control
- Synchronous active-low reset
- Fully tested with comprehensive testbench

## 🛠️ Modules
| Module              | Description                          |
|---------------------|--------------------------------------|
| `design.sv`         | Top-level integration                |
| `assignment_3.sv`   | FSM Controller (4 states)            |
| `timer_7_5sec.sv`   | 7.5 second down counter timer        |
| `testbench.sv`      | Simulation testbench                 |

## 🔄 States Description
1. **F0**: Road A Green, Road B Red  
2. **F1**: Road A Amber (7.5s), Road B Red  
3. **F2**: Road A Red, Road B Green  
4. **F3**: Road A Red, Road B Amber (7.5s)  

## 📊 Simulation
- Clock period: **10ns** in simulation (equivalent to 100ms in hardware)
- Test cases covered:
  - No traffic on Road B (Road A stays Green)
  - Traffic appears on Road B
  - Traffic on Road B is cleared

## 📁 Project Files
- `RTL_Diagram.png` — RTL Block Diagram
- `Timing_Diagram.png` — Simulation Waveform
- `assignment4_traffic.vcd` — Waveform dump file (optional)

## 🚀 How to Run Simulation
```bash
# Using EDA Playground, ModelSim, Vivado, or any Verilog simulator:
1. Add all .sv files to the project
2. Set `testbench.sv` as the top module
3. Run the simulation
