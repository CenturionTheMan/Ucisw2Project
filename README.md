# Introduction

![](IMG/Zrzut%20ekranu%202024-05-21%20111359.png?raw=true)

The Ucisw2Project is a digital circuit designed for an FPGA,
which reads key presses from a **PS/2 keyboard** and sends them to a computer through the **RS-232** serial port.
For every key, the circuit reports both its scan code and whether the key was **pressed** or **released**.

The project was created as part of the UCiSW 2 course (Digital Circuits and Embedded Systems)
at Wrocław University of Science and Technology.
It was written in VHDL and built in Xilinx ISE for the **Spartan-3E Starter Kit** board
(FPGA `xc3s500e`, package `fg320`).

# Project structure

The repository contains the whole Xilinx ISE project, including files generated during synthesis and simulation.
The most important files are:

```
Ucisw2Project/
├── Ucisw2Project.xise          # Xilinx ISE project file
├── testSchem.sch               # Top-level schematic connecting all modules
├── PS2_Rx_Module.vhd           # PS/2 receiver
├── PS2_FILTER.vhd              # Detection of key release (F0) codes
├── PS2_F0_DISPLAY.vhd          # Preparing the bytes sent to the computer
├── RS232 (1)/                  # RS-232 transmitter module (provided by the course)
├── GenIO (2)/GenIO.ucf         # Pin assignments for the Spartan-3E Starter Kit
├── ps2TestBench.vhd            # Test bench for the PS/2 receiver
├── ps2FilterTestBench.vhd      # Test bench for the filter
├── testschem.bit               # Ready bitstream for programming the FPGA
└── IMG/                        # Screenshots of the schematic, simulations and results
```

# How it works

The circuit consists of four modules connected in a chain:

1. **PS2_Rx_Module** - receives data from the keyboard. A PS/2 keyboard sends every byte as 11 bits
   (start bit, 8 data bits, parity bit and stop bit), synchronized with its own clock signal.
   The module detects falling edges of the keyboard clock, collects the bits in a shift register
   and checks the start bit, stop bit and parity. When a valid byte is received, it signals that data is ready.
2. **PS2_FILTER** - when a key is released, the keyboard first sends the special `F0` code
   and then the code of the key. The filter hides the `F0` byte itself
   and marks the next byte as belonging to a released key.
3. **PS2_F0_DISPLAY** - for every key event, prepares two bytes:
   - `01` if the key was **released**, or `02` if it was **pressed**
   - the **scan code** of the key

   It sends them one after another, waiting until the transmitter is free.
4. **RS232** - sends the bytes to the computer at 115200 bps, 8 data bits, no parity and 1 stop bit.

The `BTN_SOUTH` button on the board resets the circuit.
The schematic at the top of this page shows how the modules are connected.

# User guide

### Requirements

To build and run the project, the user needs:

- Xilinx ISE Design Suite 14.7
- the Spartan-3E Starter Kit board
- a PS/2 keyboard
- a serial cable (RS-232) and a terminal program on the computer

### Running the project

1. Open `Ucisw2Project.xise` in Xilinx ISE.
2. Generate the bitstream for `testSchem` (or use the included `testschem.bit`).
3. Program the FPGA, for example with iMPACT.
4. Connect the keyboard to the PS/2 port and the computer to the RS-232 port of the board.
5. Open a terminal on the computer with the settings **115200-8-N-1** and hex display mode.

### Result

After pressing and releasing keys, the terminal shows pairs of bytes.
For example, `02 4B` means that the key with code `4B` (the `L` key) was pressed,
and `01 4B` means that it was released.
When a key is held down, the keyboard repeats it, so `02 4B` appears several times.

![](IMG/Zrzut%20ekranu%202024-05-21%20110531.png?raw=true)

### Simulation

The modules can be tested in the ISim simulator using the included test benches.
The simulation below shows the PS/2 receiver collecting the bits of a single byte:

![](IMG/Zrzut%20ekranu%202024-05-21%20110946.png?raw=true)

# License

The project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
The RS232 module in the `RS232 (1)` folder was provided by the course
and is intended for private educational use only - see its `Readme.txt` for details.
