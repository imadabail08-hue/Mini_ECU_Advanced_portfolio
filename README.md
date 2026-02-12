# Mini ECU Advanced Portfolio Project

## Description
Advanced Electronic Control Unit (ECU) for automotive applications.
Includes FSM, Reset, PWM Fan Control, and Alarm.

## Inputs / Outputs
- `clk`    : Clock input
- `reset`  : Reset signal
- `temp`   : Temperature input
- `fan_pwm`: PWM Fan output
- `alarm`  : Alarm output

## Logic
- FSM with 4 states: IDLE → NORMAL → HOT → CRITICAL
- Reset returns system to IDLE
- PWM Fan speed changes according to temperature
- Alarm activates at CRITICAL state

## Simulation
- Waveform screenshot: `Screenshots/Waveform.png`
- Video demo: `Video/Mini_ECU_FSM.mp4`

## State Diagram
IDLE → NORMAL → HOT → CRITICAL  
Reset forces system to IDLE  

## Block Diagram
Temperature Sensor → FSM Controller → PWM Generator → Fan / Alarm
