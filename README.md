# Round Robin Arbiter

## Overview

A 4-requester Round Robin Arbiter designed in Verilog HDL.

The arbiter receives request signals from four requesters and grants access to one requester at a time. The priority rotates after a successful grant so that no requester is continuously favored when multiple requesters are requesting simultaneously.

## Features

- 4 request inputs
- 4 one-hot grant outputs
- FSM-based implementation
- Clocked design
- Synchronous reset
- Rotating priority
- One requester granted at a time
- Handles multiple simultaneous requests
- Prevents starvation through round-robin priority

## Design

The design uses four FSM states:

| State | Starting priority |
| --- | --- |
| `S0` | Requester 0 |
| `S1` | Requester 1 |
| `S2` | Requester 2 |
| `S3` | Requester 3 |

When the current highest-priority requester is not requesting, the arbiter checks the remaining requesters in round-robin order.

For example, when the arbiter is in `S1`, the priority order is:

```text
REQ1 -> REQ2 -> REQ3 -> REQ0
```

After a requester is granted, the next state rotates the priority so that other requesters get an opportunity to access the resource.

## Interface

### Inputs

| Signal | Width | Description |
| --- | --- | --- |
| `clk` | 1 | Clock |
| `rst` | 1 | Reset |
| `req[3:0]` | 4 | Request signals from four requesters |

### Outputs

| Signal | Width | Description |
| --- | --- | --- |
| `grant[3:0]` | 4 | One-hot grant signal |

Example:

```text
req   = 4'b1011
grant = 4'b0010
```

This means requester 1 is granted access.

## Verification

A Verilog testbench was developed to verify:

- Reset behavior
- Individual requester requests
- Grant generation
- Priority rotation
- Multiple simultaneous requests
- Return to the appropriate priority state after a grant
- No-request condition

Simulation was performed using a Verilog simulator, and the waveform output was inspected using GTKWave.

## Files

```text
RRA          Compiled simulation executable
rra.v        Round robin arbiter RTL design
rra_tb.v     Verilog testbench
Waveform.png Captured waveform image
```

The generated `rra.vcd` waveform file is excluded from version control by `.gitignore`.

## Tools

- Verilog HDL
- Icarus Verilog / Synopsys VCS
- GTKWave
- Linux or Windows
- Git / GitHub

## Concepts Practiced

- Finite State Machines (FSM)
- Sequential logic
- Combinational decision logic
- Priority arbitration
- One-hot grant generation
- Clock and reset handling
- RTL simulation
- Testbench development
- Waveform-based debugging
