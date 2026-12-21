# 7--floor-elevator-logic-ic
A 7-floor elevator built entirely from logic ICs, no microcontroller. Hall and in-elevator buttons share one destination register through a fast-toggling JK flip-flop. Modeled in Verilog, verified in ModelSim, simulated in Proteus and built on a breadboard.

# 7-Floor Elevator Built from Logic ICs

A 7-floor elevator built entirely from logic ICs, with no microcontroller. EE-221 Digital Logic Design project at GIKI. Modeled in Verilog, verified in ModelSim, simulated in Proteus and built on a breadboard.

**Team:** Talha Qamar, Subhan Ahmad, Narjis Batool

## Demo
[Watch the demo video](Demo%20Video.mp4)

![Hardware implementation](Hardware%20Implementation.jpeg)

## How it works
1. **Inputs:** hall buttons (Call Code) and in-elevator buttons (Panel Code) each go through a 74148 priority encoder, giving a 3-bit floor code.
2. **Call/Req FF:** a JK flip-flop with J = K = 1 toggles on a fast clock, so one destination register serves both the Call Code and the Panel Code.
3. **Destination register:** an AND-OR select stage feeds three D flip-flops (74LS74), clocked by a strobe that is high only when the enabled path has a valid press.
4. **Comparator:** a 74LS85 compares the destination with the current floor and drives the UP, STOP and DOWN LEDs.
5. **Floor counter:** a 74LS191 up/down counter moves the elevator one floor per pulse, enabled only while STOP is low. It drives a 74LS47 decoder and a seven-segment display.

## ICs used
74148 (x2), 7404, 7408, 7432, 74LS76, 74LS74, 74LS85, 74LS191, 74LS47, plus 555 timers for the mode clock and the floor pulse (about 1 Hz).

## Verification
Each block has its own Verilog module and testbench, and all tests passed in ModelSim:

| Block | Result |
|---|---|
| Encoder | PASS |
| CallReqFF | PASS |
| DestSelector | PASS |
| CodeRegister | PASS |
| Comparator (all 64 input combinations) | PASS |
| FloorCounter | PASS |
| Elevator (call 5, request 2, call 7) | PASS |

The same sequence was then simulated in Proteus and built on hardware.

## Repository contents
- `verilog/` : Verilog modules and testbenches (run in ModelSim)
- `Proteus Simulation/` : Proteus project files
- [IEEE format report.pdf : full project report
- `Demo Video.mp4` : demo of the working hardware

## Limitations and future work
The design has no delay timer, door control or CLOSE signal. It stores only one destination, so a new press overwrites the previous one, and it has no reset. Planned improvements: delay timer and door control, latching of pending requests, and a reset.

## Reference
T. L. Floyd, *Digital Fundamentals*, 11th ed., Pearson, 2015.
