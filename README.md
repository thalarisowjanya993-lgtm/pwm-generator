# PWM Generator using Verilog HDL

## 📌 Project Overview

This project implements a **Pulse Width Modulation (PWM) Generator** using **Verilog HDL**.

Pulse Width Modulation is a technique used to control the average power delivered to a device by changing the **duty cycle** of a digital signal while maintaining a constant frequency.

The designed PWM generator uses an **8-bit counter** to generate a PWM signal with an adjustable duty cycle from **0% to 100%**.

---

## 🎯 Objectives

The main objectives of this project are:

* To design a PWM generator using Verilog HDL.
* To generate a digital PWM signal with a fixed frequency.
* To control the PWM duty cycle using an 8-bit input.
* To verify the design using a testbench.
* To simulate the design and analyze the output waveform.
* To demonstrate the design using GitHub.

---

## ⚙️ Features

* 8-bit PWM resolution
* Adjustable duty cycle
* Duty cycle range: **0%–100%**
* Synchronous digital design
* Active-high reset
* Synthesizable Verilog code
* Verilog testbench included
* Simulation waveform included

---

## 🧩 Block Diagram

```text
                    +----------------------+
                    |                      |
        clk ------>|                      |
                    |                      |
      reset ------>|    PWM Generator     |------> pwm_out
                    |                      |
 duty_cycle[7:0] -->|                      |
                    |                      |
                    +----------------------+
```

---

## 🧠 Working Principle

The PWM generator uses an **8-bit counter** that continuously counts from `0` to `255`.

The counter value is compared with the `duty_cycle` input.

```text
if counter < duty_cycle
    pwm_out = 1
else
    pwm_out = 0
```

Therefore, changing the duty-cycle value changes the amount of time that the PWM output remains HIGH during each period.

### Example

For an 8-bit PWM:

| Duty Cycle | Input Value | Expected Output         |
| ---------: | ----------: | ----------------------- |
|         0% |           0 | Always LOW              |
|        25% |          64 | HIGH for ~25% of period |
|        50% |         128 | HIGH for ~50% of period |
|        75% |         192 | HIGH for ~75% of period |
|       100% |         255 | Always HIGH             |

---

## 📁 Project Structure

```text
pwm-generator/
│
├── README.md
│
├── rtl/
│   └── pwm_generator.v
│
├── tb/
│   └── pwm_generator_tb.v
│
├── simulation/
│   ├── pwm.vcd
│   └── waveform.png
│
└── docs/
    └── pwm_block_diagram.png
```

---

## 🔌 Module Ports

### `pwm_generator`

| Port         | Direction | Width | Description        |
| ------------ | --------- | ----: | ------------------ |
| `clk`        | Input     |     1 | Clock signal       |
| `reset`      | Input     |     1 | Active-high reset  |
| `duty_cycle` | Input     |     8 | Duty-cycle control |
| `pwm_out`    | Output    |     1 | PWM output         |

---

## 🛠️ Tools Used

* **Verilog HDL**
* **Icarus Verilog**
* **GTKWave**
* **Git**
* **GitHub**

---

## 🧪 Verification

The PWM generator is tested using a Verilog testbench.

The following duty-cycle values are verified:

```text
0%
25%
50%
75%
100%
```

The testbench generates a **VCD waveform file**, which can be viewed using GTKWave.

---

## ▶️ Simulation

### Step 1 — Compile

```bash
iverilog -o pwm_sim rtl/pwm_generator.v tb/pwm_generator_tb.v
```

### Step 2 — Run the simulation

```bash
vvp pwm_sim
```

### Step 3 — Open the waveform

```bash
gtkwave pwm.vcd
```

Add the following signals in GTKWave:

```text
clk
reset
duty_cycle
uut.counter
pwm_out
```

---

## 📊 Simulation Results

The expected waveform demonstrates that the PWM frequency remains constant while the HIGH time changes according to the duty-cycle input.

### 0% Duty Cycle

```text
PWM: __________________________________
```

### 25% Duty Cycle

```text
PWM: ____██______██______██______██____
```

### 50% Duty Cycle

```text
PWM: ________████________████________██
```

### 75% Duty Cycle

```text
PWM: __________██████________██████____
```

### 100% Duty Cycle

```text
PWM: ███████████████████████████████████
```

---

## 📈 Results

The simulation verifies that:

* **0% duty cycle** produces a LOW output.
* **25% duty cycle** produces a PWM signal with approximately 25% HIGH time.
* **50% duty cycle** produces approximately equal HIGH and LOW times.
* **75% duty cycle** produces approximately 75% HIGH time.
* **100% duty cycle** produces a HIGH output.

Thus, the PWM generator successfully generates a controllable PWM signal.

---

## 🚀 Applications

PWM generators are commonly used in:

* DC motor speed control
* LED brightness control
* Servo motor control
* Fan speed control
* Robotics
* Power electronics
* Switching converters
* Embedded systems

---

## 🔮 Future Improvements

Possible improvements include:

* Programmable PWM frequency
* 10-bit or 12-bit PWM resolution
* Multiple PWM channels
* FPGA hardware implementation
* Programmable frequency and duty cycle
* Dead-time generation
* Processor interface such as AXI or APB

---

## 👨‍💻 Author

**Your Name**

### Project

**PWM Generator using Verilog HDL**

This project demonstrates RTL design, functional verification, and simulation of a configurable PWM generator.

---

## 📜 License

This project is created for **educational and academic purposes**.
