# J1939 Chassis Interface

CODESYS V3.5 control project for a superstructure controller that listens to the CAN bus of a truck chassis. It reads five standard SAE J1939 parameter groups, decodes the signals it needs, watches the diagnostic messages of the chassis and decides whether the superstructure may work. The machine on top does not matter: a crane, a pump, a compactor or a platform uses the same interface.

> [!NOTE]
> GitHub has no IEC 61131-3 Structured Text highlighting, so `.st` files are mapped to Pascal, its closest relative. **The "Pascal" label on each repo means Structured Text.**

All logic is written in Structured Text. The project runs in the CODESYS simulation with a built-in chassis model, so no CAN hardware is needed.

> **Not a Real Vehicle.** This is a demonstration and training project. The chassis, its ECUs and the drive profile are an invented scenario. It was never commissioned or run on a real vehicle. The default signal positions, scales and source addresses must be checked against the documentation of the chassis before use.

> **Not a Safety Design.** The work permit is an operational interlock. It blocks on missing or bad data, but it is not a safety function and does not replace a risk assessment. An interlock that protects people belongs in a safety-rated chain.

## Requirements

- CODESYS V3.5 SP21 (created and compiled with 3.5.21.0)
- CODESYS Control Win V3 x64 simulation, no hardware needed
- Libraries: Standard, plus the CODESYS visualization libraries that the visualization adds

The project compiles with 0 errors and 0 warnings.

> **Windows with Turkish Regional Format (tr-TR):** CODESYS 3.5.21.0 can then report C138 "No matching 'FB_Init' method found" for the visualization objects. Start CODESYS with the en-US culture, for example with a startup script (`--runscript`) that sets `CultureInfo.DefaultThreadCurrentCulture` to en-US, or set the Windows format to English.

## Parameter Groups

| PGN | Name | Signals | Default Timeout | Default Source |
| --- | --- | --- | --- | --- |
| 61444 | EEC1 | Engine speed, actual and demand torque | 100 ms | 0 |
| 65265 | CCVS1 | Vehicle speed, parking brake, service brake, clutch, PTO governor state | 300 ms | Any |
| 65262 | ET1 | Coolant and oil temperature | 3 s | 0 |
| 65263 | EFL/P1 | Oil pressure, fuel pressure, coolant level | 1.5 s | 0 |
| 65226 | DM1 | Lamp states and active trouble codes (SPN, FMI, occurrence count) | 3 s | Any |

The interface only receives. It sends no request, no address claim and no transport protocol answer. DM1 messages with more than one trouble code arrive through the transport protocol (TP BAM) and are put together per sender.

## Work Permit

`GVL_Chassis.g_xPermit` is TRUE when the superstructure may work. `GVL_Chassis.g_eBlock` names the first reason that blocks:

| Reason | Condition | Default |
| --- | --- | --- |
| InvalidCfg | Interlock configuration not valid | |
| SpeedNotValid, SpeedHigh | Vehicle speed missing, or above the limit | 3 km/h, back below 2 km/h |
| RpmNotValid, RpmLow, RpmHigh | Engine speed missing, or outside the window | 600 to 2,200 rpm, 50 rpm hysteresis |
| ParkBrakeNotValid, ParkBrakeNotSet | Parking brake state missing, or not set | Required |
| PtoNotValid, PtoNotActive | PTO state missing, or not active | Not required |

## Architecture

| Layer | Objects |
| --- | --- |
| CAN Port | `I_CanPort` (contract), `FB_CanPortSim` (simulated port) |
| J1939 Receive | `PRG_J1939Rx`, `FN_J1939ParseId`, `FN_J1939BuildId`, `FB_TpBamRx` |
| Decode | `PRG_SpnDecode`, `FB_SpnSignal`, `FN_SpnExtract`, `FN_SpnClassify`, `FB_Dm1Decoder` |
| Application | `PRG_ChassisData`, `ST_ChassisData`, `FB_SuperstructurePermit` |
| Coordinator | `PRG_Main`: call order, permit, events, alarms |
| Configuration | `PVL_ChassisIfCfg` (active, persistent), `GVL_ChassisIfCfgDflt`, `GVL_ChassisIfCfgLim`, `PRG_CfgManager`, `FN_ValChassisIfCfg` |
| Alarms and Log | `FB_AlarmManager`, `GVL_AlarmDef`, `FB_EventLog` |
| HMI | `GVL_Hmi` (commands and status), `PRG_Hmi`; visualizations `Visu_ChassisLive` (start page) and `Visu_Diagnostics` |
| Simulation | `PRG_SimChassisEcu`, `GVL_Sim` |
| Tests | `PRG_TestRunner`, `GVL_Test` |

Everything that differs from chassis to chassis is in one structure, `ST_ChassisIfCfg`: bitrate, source filters, timeouts, signal positions, scales, limits and log selection. A change goes into an edit copy first, and only a valid edit copy becomes active.

To use the interface on a controller, write one adapter that implements `I_CanPort` with the CAN driver of the target. The adapter is not part of this repository.

Task: `MainTask`, cyclic 10 ms, calls `PRG_Main`. `VISU_TASK` (100 ms) runs the visualization and the display programs `PRG_HmiHeader`, `PRG_HmiChassisLive` and `PRG_HmiDiagnostics`.

The full design, with the signal table, the state machines and the design decisions, is in [DESIGN.md](DESIGN.md).

## Alarms

11 alarms: bus off, invalid configuration, one timeout per parameter group, red stop lamp, amber warning lamp, aborted transport session and receive backlog. A latching alarm stays until it is acknowledged and its cause is gone. The two lamp alarms follow the lamps, because the chassis owns those faults.

`FB_EventLog` keeps the newest 64 events (configurable up to 128) in a ring buffer: timeouts and recoveries, trouble codes that appear or leave, permit changes, bus off, aborted sessions and loaded defaults. The diagnostics page shows the newest eight.

## Simulation

`GVL_Sim.g_xSimEnable` (default TRUE) lets `PRG_SimChassisEcu` send the frames of an engine ECU (source 0) and an instrument cluster (source 23) into the simulated port. A 60 s drive profile (`g_xProfileRun`, default TRUE) parks, runs the PTO, drives, brakes and parks again, so the permit is given and lost on its own.

**Set `g_xSimEnable` to FALSE on a real controller** and connect the adapter of the target to `GVL_CanPort.g_itfPort`.

Fault injection through `GVL_Sim.g_stSimFault`:

| Switch | Effect | Result |
| --- | --- | --- |
| `xDropEec1` | EEC1 not sent | EEC1 timeout alarm, permit blocked (RpmNotValid) |
| `xDropCcvs1` | CCVS1 not sent | CCVS1 timeout alarm, permit blocked (SpeedNotValid) |
| `xBusOff` | Port reports bus off | Bus off alarm, all parameter groups time out, permit blocked |
| `xRogueSender` | EEC1 also from source 1 | Rejected by the source filter, permit stays |
| `xSpeedNotAvailable` | Vehicle speed sent as Not Available | Permit blocked (SpeedNotValid) |
| `xRpmError` | Engine speed sent in the error range | Permit blocked (RpmNotValid) |
| `xDm1Single` | One active trouble code | One list entry, amber warning lamp alarm |
| `xDm1Multi` | Three active trouble codes through TP BAM | Three list entries, red stop lamp and amber warning lamp alarms |
| `xBamLostPacket` | With `xDm1Multi`: second data packet skipped | Session aborted, TP alarm, then DM1 timeout |
| `xFrameBurst` | 100 extra frames in one cycle | Receive backlog alarm, no frame lost |

## Tests

`PRG_TestRunner` runs 23 tests inside the PLC in about 12 s: identifier parsing, bit fields, signal states, DM1 and transport protocol, source filter, timeout actions, permit and configuration. Start them with Run Tests on the diagnostics page or with `GVL_Test.g_xRun`. All 23 pass in the simulation.

## Running It

1. Open `src/j1939_chassis_interface.project` in CODESYS V3.5 SP21.
2. Build and check for 0 errors and 0 warnings.
3. Go online with the simulation (`Online > Simulation`, then `Online > Login`) and start the application.
4. Open `Visu_ChassisLive` and watch the drive profile give and block the permit.
5. Set a switch in `GVL_Sim.g_stSimFault` to inject a fault, clear it and press Acknowledge on `Visu_Diagnostics`.

## Folder Layout

- `src/j1939_chassis_interface.project`: The CODESYS Project
- `src/j1939_chassis_interface.hmi.json`: Source of the Two HMI Pages (Chassis Live Data and Diagnostics) with Their Variable Bindings
- `st/`: Every Object Exported as a `.st` File, for Reading and Diffs
- `xml/`: PLCopen XML Export
- `DESIGN.md`: Design Sheet

## License

[MIT](LICENSE) © 2026 Ridvan Kahraman (IGNI Code)

CODESYS and its libraries, device descriptions and runtime components are not covered by this license. See [NOTICE](NOTICE).
