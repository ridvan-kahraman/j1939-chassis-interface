# Design Sheet: J1939 Chassis Interface

## 1. Scenario

A superstructure controller sits on a truck chassis and listens to the chassis CAN bus. It reads five standard SAE J1939 parameter groups from the chassis ECUs, decodes the signals it needs, watches the diagnostic messages and decides whether the superstructure may work. The machine on top does not matter: a crane, a pump, a compactor or a platform uses the same interface. Everything that differs from chassis to chassis (bitrate, source addresses, timeouts, signal positions, limits) comes from one configuration structure. A simulated chassis ECU replaces the bus, so every path, including every fault, runs without hardware.

## 2. Layers

```
 HMI            GVL_Hmi.g_stCmd (operator writes)        GVL_Hmi.g_stStatus (operator reads)
                     |                                          ^
 Coordination   PRG_Main: call order, permit, alarms, log, HMI status
                     |                                          ^
 Application    PRG_ChassisData -> ST_ChassisData (named, scaled, validated signals)
                     |                                          ^
 Decode         PRG_SpnDecode (FB_SpnSignal x13)     FB_Dm1Decoder (lamps + active DTC list)
                     |                                          ^
 J1939 Rx       PRG_J1939Rx: drain port, parse ID, match PGN, SA / DA filter, TP BAM, supervision
                     |                                          ^
 CAN Port       I_CanPort: Open, ReadFrame, WriteFrame, IsBusOk
                     |
                FB_CanPortSim (in this repo)  /  hardware adapter (target specific, not in this repo)
                     ^
 Simulation     PRG_SimChassisEcu: writes J1939 frames into FB_CanPortSim, fault injection by GVL_Sim

 Alarm          FB_AlarmManager in PRG_Main; lower layers only raise flags
 Log            FB_EventLog in PRG_Main; lower layers only report events
 Test           PRG_TestRunner: unit tests on the functions, scenario tests through the simulation
```

Rules:

- Each layer talks only to the one below it, through structs in GVLs.
- The J1939 layer delivers raw payload bytes and a status per PGN. It does not scale anything.
- The decode layer never touches the port. The application reads only `ST_ChassisData`, never a CAN byte.
- The core never calls a CAN driver directly. A target uses it by writing one adapter that implements `I_CanPort`.
- The simulation writes only into the simulated port and reads only `GVL_Sim`.

Task: `MainTask`, cyclic 10 ms. Call order inside `PRG_Main`:

1. `PRG_TestRunner` (first, so its configuration commands reach `PRG_CfgManager` in the same cycle)
2. `PRG_CfgManager` (configuration)
3. `FB_EventLog` (used size, clear command)
4. `PRG_SimChassisEcu` (only while `GVL_Sim.g_xSimEnable`)
5. `PRG_J1939Rx` (receive side first)
6. `PRG_SpnDecode`, `FB_Dm1Decoder`
7. `PRG_ChassisData`
8. Permit, events, alarms
9. `PRG_Hmi` (status for the pages, one-scan commands cleared)

`VISU_TASK` (100 ms) runs the two visualization pages and their helper programs `PRG_HmiHeader`, `PRG_HmiChassisLive` and `PRG_HmiDiagnostics`.

## 3. Object List

| Object | Layer | Job |
| --- | --- | --- |
| `ST_CanFrame`, `AR_CanData`, `EN_CanByte` | CAN Port | One CAN frame: 29-bit ID, DLC, data bytes 1 to 8 indexed by `EN_CanByte` |
| `EN_CanBitrate` | CAN Port | 250 or 500 kbit/s |
| `I_CanPort` | CAN Port | Contract: `Open`, `ReadFrame`, `WriteFrame`, `IsBusOk` |
| `FB_CanPortSim` | CAN Port | `I_CanPort` over a ring buffer; bus off injection |
| `GVL_CanPort` | CAN Port | The simulated port and the port in use, `g_itfPort` |
| `GVL_J1939Const` | J1939 Rx | Protocol constants, buffer sizes and capacities |
| `ST_J1939Id`, `FN_J1939ParseId` | J1939 Rx | Priority, PGN (PDU1 / PDU2), destination, source |
| `FN_J1939BuildId` | J1939 Rx | Inverse of the parse, used by the simulation and the tests |
| `FN_PgnText` | J1939 Rx | Short name of a parameter group for the event log |
| `EN_PgnIdx`, `ST_PgnCfg`, `ST_PgnRx`, `EN_PgnState`, `EN_TimeoutAction` | J1939 Rx | PGN table, received payload and state per PGN |
| `FB_TpBamRx`, `EN_TpState` | J1939 Rx | Transport protocol BAM reassembly, one session per sender |
| `PRG_J1939Rx` | J1939 Rx | Drain the port, dispatch frames, supervise timeouts |
| `ST_J1939Msg`, `ST_RxDiag`, `GVL_J1939Rx` | J1939 Rx | Message queue, receive diagnostics and the state per PGN |
| `FN_SpnExtract` | Decode | Unsigned bit field from the payload, Intel byte order |
| `FN_SpnClassify`, `EN_SpnState` | Decode | Valid, Error indicator, Not Available, by bit length |
| `EN_SpnIdx`, `ST_SpnCfg`, `ST_SpnValue`, `EN_SpnKind` | Decode | SPN table and decoded value with state |
| `FB_SpnSignal` | Decode | Extract, classify, scale, range check, filter, timeout action |
| `PRG_SpnDecode`, `GVL_Spn` | Decode | Runs `FB_SpnSignal` over `EN_SpnIdx`; decoded values |
| `ST_Dtc`, `EN_LampState`, `ST_Dm1Status`, `ST_Dm1Src`, `FB_Dm1Decoder` | Decode | DM1 lamps and active DTC list per source |
| `ST_ChassisData`, `EN_SwitchState`, `FN_SwitchState`, `PRG_ChassisData` | Application | Named signals for the superstructure |
| `ST_InterlockCfg`, `EN_PermitBlock`, `FB_SuperstructurePermit`, `FN_PermitBlockText` | Coordination | Generic, configurable work permit and its block reason as text |
| `EN_AlarmId`, `EN_AlarmClass`, `ST_Alarm`, `ST_AlarmDef`, `GVL_AlarmDef`, `GVL_Alarm`, `FB_AlarmManager` | Alarm | Latch, acknowledge, active count |
| `EN_LogEvent`, `ST_LogEntry`, `ST_LogCfg`, `FB_EventLog`, `GVL_Log`, `FN_LogEventText` | Log | Ring buffer of events and the text of an entry |
| `ST_ChassisIfCfg`, `PVL_ChassisIfCfg`, `GVL_ChassisIfCfgDflt`, `GVL_ChassisIfCfgLim`, `ST_ChassisIfCfgLim`, `GVL_Cfg` | Config | Active, default, limit and edit configuration |
| `FN_ValPgnCfg`, `FN_ValSpnCfg`, `FN_ValInterlockCfg`, `FN_ValChassisIfCfg`, `PRG_CfgManager` | Config | Validation, load defaults, apply edits |
| `ST_SimFaultCmd`, `GVL_Sim`, `PRG_SimChassisEcu` | Simulation | Chassis ECU model and fault injection |
| `EN_TestId`, `EN_TestPhase`, `ST_TestResult`, `GVL_Test`, `PRG_TestRunner` | Test | Test cases and results |
| `ST_HmiCmd`, `ST_HmiStatus`, `GVL_Hmi`, `PRG_Hmi` | HMI | Page data |
| `Visu_ChassisLive`, `Visu_Diagnostics`, `Visu_DtcList`, `Visu_EventLog` | HMI | Start page, diagnostics page and the two lists shown on it |
| `PRG_HmiHeader`, `PRG_HmiChassisLive`, `PRG_HmiDiagnostics` | HMI | Display values of the pages (bar positions, shown states) |
| `PRG_Main` | Coordination | Call order and coordination only |

31 POUs (11 programs, 7 function blocks, 12 functions, 1 interface) plus 38 methods and 4 properties; about 7,000 lines of ST with headers and layout.

Folders in the CODESYS project:

```
PRG_Main                      Call Order, Called by MainTask
01 Types                      CAN Frame, PGN and SPN Index Types
02 GVLs                       Protocol Constants
04 Modules
  01 Chassis Bus
    01 CAN Port
    02 J1939 Rx
  02 Chassis Signals
    01 SPN Decode
    02 DM1 Monitor
    03 Chassis Data
  03 Interlocks
  04 Logger
  05 HMI
05 Config                     Configuration of the Whole Interface
06 Alarms and Warnings
07 Simulation
08 Tests
```

Every module, `05 Config` and `06 Alarms and Warnings` use the same sub-folders, and an empty one is left out:

| Folder | Content |
| --- | --- |
| `01 Types` | Structures and Enums |
| `02 GVLs` | Global, Persistent, Default and Limit Lists |
| `03 Logic` | Function Blocks, Functions and Interfaces Only |
| `04 Modules` | The Programs That Run Them |

`FN_ValPgnCfg`, `FN_ValSpnCfg` and `FN_ValInterlockCfg` sit in the module whose structure they validate. There is no top-level `03 Logic`, because every building block belongs to one module.

## 4. CAN and J1939 Basics Used Here

29-bit identifier:

| Bits | Field |
| --- | --- |
| 28..26 | Priority |
| 25 | Extended Data Page (EDP) |
| 24 | Data Page (DP) |
| 23..16 | PDU Format (PF) |
| 15..8 | PDU Specific (PS): destination address if PF < 240, group extension if PF >= 240 |
| 7..0 | Source Address (SA) |

PGN by mask: `PGN = (ID >> 8) AND 16#3FFFF`, and for PDU1 (PF < 240) the PS byte is cleared, because it is the destination and not part of the PGN. Priority and source address are never part of the match. A PDU1 frame is accepted only when its destination is the own address or the global address 255.

Payload: bytes 1 to 8, as numbered in the J1939 documents. Multi-byte values are Intel (least significant byte first). A signal position is given as a start bit 0 to 63, where bit 0 is byte 1 bit 1:

```
uiStartBit = (Byte - 1) * 8 + (Bit - 1)
```

Signal states by bit length:

| Length | Valid | Error Indicator | Not Available |
| --- | --- | --- | --- |
| 2 bits | 0 to 1 | 2 | 3 |
| 4 bits | 0 to 13 | 14 | 15 |
| 5 bits | 0 to 29 | 30 | 31 |
| 8 bits | 0 to 250 | 254 | 255 |
| 16 bits | 0 to 64,255 | 65,024 to 65,279 | 65,280 to 65,535 |

Values between the valid range and the error range (251 to 253 for 8 bits) are reserved and read as Error.

## 5. PGN and SPN Table (Defaults)

The default positions and scales are the published J1939 values. They live only in `GVL_ChassisIfCfgDflt` and must be checked against the chassis documentation before use.

| PGN | Name | Default Rate | Default Timeout | Default Source |
| --- | --- | --- | --- | --- |
| 61444 | EEC1 Electronic Engine Controller 1 | 10 to 20 ms | 100 ms | 0 (Engine #1) |
| 65265 | CCVS1 Cruise Control / Vehicle Speed 1 | 100 ms | 300 ms | Any (filter off) |
| 65262 | ET1 Engine Temperature 1 | 1 s | 3 s | 0 |
| 65263 | EFL/P1 Engine Fluid Level / Pressure 1 | 500 ms | 1.5 s | 0 |
| 65226 | DM1 Active Diagnostic Trouble Codes | 1 s | 3 s | Any (filter off) |

| SPN Index | SPN | PGN | Start Bit | Length | Scale | Offset | Range |
| --- | --- | --- | --- | --- | --- | --- | --- |
| EngineSpeed | 190 | EEC1 | 24 | 16 | 0.125 rpm | 0 | 0 to 8,031.875 rpm |
| ActualTorque | 513 | EEC1 | 16 | 8 | 1 % | -125 | -125 to 125 % |
| DemandTorque | 512 | EEC1 | 8 | 8 | 1 % | -125 | -125 to 125 % |
| VehicleSpeed | 84 | CCVS1 | 8 | 16 | 1/256 km/h | 0 | 0 to 250.996 km/h |
| ParkBrake | 70 | CCVS1 | 2 | 2 | 1 | 0 | 0 Not Set, 1 Set |
| BrakeSwitch | 597 | CCVS1 | 28 | 2 | 1 | 0 | 0 Released, 1 Pressed |
| ClutchSwitch | 598 | CCVS1 | 30 | 2 | 1 | 0 | 0 Released, 1 Pressed |
| PtoGovState | 976 | CCVS1 | 48 | 5 | 1 | 0 | 0 Off / Disabled, Other Valid Values Active |
| CoolantTemp | 110 | ET1 | 0 | 8 | 1 degC | -40 | -40 to 210 degC |
| OilTemp | 175 | ET1 | 16 | 16 | 0.03125 degC | -273 | -273 to 1,734.97 degC |
| FuelPressure | 94 | EFL/P1 | 0 | 8 | 4 kPa | 0 | 0 to 1,000 kPa |
| OilPressure | 100 | EFL/P1 | 24 | 8 | 4 kPa | 0 | 0 to 1,000 kPa |
| CoolantLevel | 111 | EFL/P1 | 56 | 8 | 0.4 % | 0 | 0 to 100 % |

DM1 (PGN 65226) is not in the SPN table. `FB_Dm1Decoder` reads it as a structure:

| Bytes | Content |
| --- | --- |
| 1 | Lamps, 2 bits each: Malfunction (bits 8-7), Red Stop (6-5), Amber Warning (4-3), Protect (2-1) |
| 2 | Lamp flash states, same layout |
| 3 to 6 | DTC 1: SPN bits 0-7 (byte 3), 8-15 (byte 4), 16-18 (byte 5 bits 8-6); FMI (byte 5 bits 5-1); conversion method (byte 6 bit 8); occurrence count (byte 6 bits 7-1) |
| 7 to 10, ... | DTC 2, ... (more than one DTC arrives through TP BAM) |

A DTC with SPN 0 and FMI 0 means "no active DTC". A DTC with conversion method 1 uses an old SPN layout: it is listed with its raw bytes and flagged, not decoded.

Transport protocol (only BAM, only receive):

| PGN | Name | Use |
| --- | --- | --- |
| 60416 | TP.CM | Control byte 32 = BAM: total size, packet count, PGN of the packed message |
| 60160 | TP.DT | Sequence number 1 to 255, then 7 data bytes |

## 6. Configuration

`ST_ChassisIfCfg`, one structure for everything that changes from chassis to chassis:

| Member | Type | Meaning |
| --- | --- | --- |
| `eBitrate` | `EN_CanBitrate` | 250 or 500 kbit/s |
| `usiOwnAddr` | USINT | Own address for PDU1 destination filtering (receive only, no address claim) |
| `astPgn` | ARRAY[EN_PgnIdx] OF ST_PgnCfg | Per PGN: `xEnable`, `udiPgn`, `xSaFilterEn`, `usiSa`, `tTimeout`, `eTimeoutAction` |
| `astSpn` | ARRAY[EN_SpnIdx] OF ST_SpnCfg | Per SPN: `xEnable`, `ePgn`, `uiStartBit`, `usiBitLen`, `eKind`, `rScale`, `rOffset`, `rMin`, `rMax`, `tFilter`, `rDefault` |
| `stInterlock` | ST_InterlockCfg | Speed, rpm window, park brake and PTO conditions |
| `stLog` | ST_LogCfg | `uiBufSize`, `axLogPgn` (which PGNs log timeouts), `xDm1History`, `xPermitHistory` |

`EN_TimeoutAction` on a PGN timeout, for all SPNs of that PGN:

| Value | Action | Value Seen by the Application |
| --- | --- | --- |
| HoldLast | Keep the last valid value, state `Timeout` | Last value, not valid |
| UseDefault | Use `rDefault` of each SPN, state `Timeout` | Default, not valid |
| SetInvalid | Value 0, state `Timeout` | 0, not valid |

In every case `xValid` is FALSE after a timeout, so a consumer that checks `xValid` is always safe. The action only decides which number the HMI and the log see.

`EN_SpnKind`: `Analog` uses `tFilter` as a first-order filter time constant; `Discrete` uses `tFilter` as a stable time before a new state is accepted.

`ST_InterlockCfg`:

| Member | Meaning | Default |
| --- | --- | --- |
| `xSpeedCheckEn`, `rSpeedMaxKph`, `rSpeedHystKph` | Vehicle speed must be below the limit; permit returns below limit minus hysteresis | TRUE, 3.0, 1.0 |
| `xRpmCheckEn`, `rRpmMin`, `rRpmMax`, `rRpmHyst` | Engine speed must stay inside the window | TRUE, 600, 2,200, 50 |
| `xParkBrakeReq` | Park brake must be set | TRUE |
| `xPtoReq` | PTO governor state must be valid and not Off (0) | FALSE |

Configuration handling, `PRG_CfgManager`:

1. First cycle: validate `PVL_ChassisIfCfg.g_stActive`. If invalid, load `GVL_ChassisIfCfgDflt` and validate again.
2. Load Defaults command: copy the defaults into the edit copy.
3. Apply command: validate the edit copy; only a valid edit copy becomes active. The active configuration is never invalid.
4. Every element is checked by `FN_ValPgnCfg`, `FN_ValSpnCfg` or `FN_ValInterlockCfg` against `GVL_ChassisIfCfgLim` (PGN range, timeout window, bit field inside 64 bits, bit length 1 to 32, scale not 0, min < max, rpm min < max, buffer size inside capacity).

## 7. Receive Path and Timing

`PRG_J1939Rx` every cycle:

1. If the port reports bus off, mark it for the alarm and skip the read (PGN timeouts follow on their own).
2. Read frames until the port is empty or `c_uiMaxFramesPerCycle` (64) is reached. At 500 kbit/s a 10 ms cycle sees at most about 40 extended frames, so 64 leaves headroom. If frames remain after 64, `xRxBacklog` is set for diagnostics.
3. Each frame on its own (no "last frame wins"): parse the ID; drop 11-bit frames; drop PDU1 frames not addressed to the own address or to 255.
4. TP.CM / TP.DT go to the BAM session of their sender. A finished session hands its buffer to the PGN it carries (only DM1 here).
5. Other frames: find the PGN in the table (`EN_PgnIdx`); check `xEnable` and the source filter; store payload, DLC, source and receive time; set `xNewData`; count accepted and rejected frames.
6. After the drain, supervise every PGN: `EN_PgnState` Disabled, WaitFirst, Ok, Timeout. The timer restarts on each accepted frame.

`FB_TpBamRx`, `EN_TpState`:

| State | Leaves When |
| --- | --- |
| Idle | TP.CM BAM for a PGN in the table, size inside the buffer -> Receiving |
| Receiving | Next sequence number -> stay; last packet -> Complete; wrong sequence -> Aborted; 750 ms without a packet -> Aborted; new BAM from the same sender -> restart Receiving |
| Complete | Buffer taken by the consumer -> Idle |
| Aborted | Counted, logged -> Idle |

The session pool holds four senders (`EN_TpSlot`); a fifth sender is counted as rejected.

## 8. Permit and Alarms

`FB_SuperstructurePermit` gives `o_xPermit` (TRUE = superstructure may work) and `o_eBlock`, the first reason that blocks, in this order:

| No | `EN_PermitBlock` | Condition |
| --- | --- | --- |
| 0 | None | Permit given |
| 1 | InvalidCfg | Interlock configuration invalid |
| 2 | SpeedNotValid | Speed check on and vehicle speed not valid (timeout, Error, Not Available) |
| 3 | SpeedHigh | Vehicle speed above the limit |
| 4 | RpmNotValid | Rpm check on and engine speed not valid |
| 5 | RpmLow | Engine speed below the window |
| 6 | RpmHigh | Engine speed above the window |
| 7 | ParkBrakeNotValid | Park brake required and its state not valid |
| 8 | ParkBrakeNotSet | Park brake required and not set |
| 9 | PtoNotValid | PTO required and its state not valid |
| 10 | PtoNotActive | PTO required and not active |

Missing or bad data always blocks. Hysteresis applies to speed and rpm, so the permit does not chatter at the limit.

Alarms (`EN_AlarmId`):

| No | Alarm | Class | Latching |
| --- | --- | --- | --- |
| 1 | CAN Bus Off | Fault | yes |
| 2 | Configuration Invalid (Defaults Loaded) | Warning | yes |
| 3 | EEC1 Timeout | Fault | yes |
| 4 | CCVS1 Timeout | Fault | yes |
| 5 | ET1 Timeout | Warning | yes |
| 6 | EFL/P1 Timeout | Warning | yes |
| 7 | DM1 Timeout | Warning | yes |
| 8 | Chassis Red Stop Lamp On | Fault | no |
| 9 | Chassis Amber Warning Lamp On | Warning | no |
| 10 | TP Session Aborted | Warning | yes |
| 11 | Receive Backlog | Warning | yes |

A latching alarm stays until it is acknowledged and its cause is gone. The red stop lamp alarm follows the lamp: the chassis owns that fault.

## 9. Log

`FB_EventLog`: ring buffer, capacity `c_uiLogCapacity` (128), used size `uiBufSize` from the configuration. Methods `AddEvent`, `ReadNewest`, `Clear`; properties `Count`, `Overwritten`. Each entry: time since start in ms, event, source address, PGN, SPN, FMI.

| Event | Logged When |
| --- | --- |
| PgnTimeout, PgnRecovered | State change of a PGN selected in `axLogPgn` |
| DtcActive, DtcCleared | DTC appears in or leaves the active list (`xDm1History`) |
| PermitLost, PermitGiven | Permit changes (`xPermitHistory`), with the block reason |
| BusOff, TpAborted, CfgDefaultsLoaded | Always |

## 10. Simulation and Test Paths

`PRG_SimChassisEcu` sends, with `FN_J1939BuildId`:

| Sender | Source | PGNs |
| --- | --- | --- |
| Engine | 0 | EEC1 every 20 ms, ET1 every 1 s, EFL/P1 every 500 ms, DM1 every 1 s |
| Instrument Cluster | 23 | CCVS1 every 100 ms |

A drive profile moves the vehicle (speed up, slow down, stop), sets the park brake, engages the PTO and raises the engine speed, so the permit is gained and lost on its own.

Fault injection through `GVL_Sim.g_stSimFault`:

| Switch | Effect | Expected Result |
| --- | --- | --- |
| `xDropEec1` | EEC1 not sent | EEC1 Timeout, rpm not valid, permit blocked (RpmNotValid) |
| `xDropCcvs1` | CCVS1 not sent | CCVS1 Timeout, permit blocked (SpeedNotValid) |
| `xBusOff` | Port reports bus off | Bus Off alarm, all PGNs time out |
| `xRogueSender` | EEC1 also from source 1 with other values | Rejected while the EEC1 source filter is on |
| `xSpeedNotAvailable` | Vehicle speed bytes 255 255 | SPN state Not Available, permit blocked |
| `xRpmError` | Engine speed bytes in the error range | SPN state Error, permit blocked |
| `xDm1Single` | One active DTC, single frame | One entry, amber lamp |
| `xDm1Multi` | Three active DTCs through BAM | Three entries, red stop lamp |
| `xBamLostPacket` | Second TP.DT skipped | Session aborted, list unchanged, TP alarm |
| `xFrameBurst` | 100 extra frames in one cycle | Receive backlog flag |

`PRG_TestRunner` (start with `GVL_Test.g_xRun` or the test button on the HMI): unit tests call the functions with fixed inputs; scenario tests set a fault switch, wait a settle time and check the outputs. Results in `GVL_Test.g_astResult[EN_TestId]` and the pass / fail counters.

| Group | Tests |
| --- | --- |
| Identifier | PDU2 parse, PDU1 parse with destination, build / parse round trip |
| Bit Field | 16-bit Intel value, 2-bit field, 5-bit field, field at bit 56 |
| States | 8-bit Not Available, 16-bit Error, 2-bit Not Available, reserved 8-bit value |
| DM1 | No DTC, one DTC, three DTCs through BAM, BAM sequence gap |
| Supervision | Source filter reject, timeout with HoldLast, UseDefault and SetInvalid |
| Permit | Speed high, park brake not set, data lost |
| Config | Invalid edit copy is not applied |

## 11. What Each Module Shows

| Module | Shows |
| --- | --- |
| CAN Port | Hardware independence through an interface; the same core runs on any target |
| J1939 Rx | 29-bit identifier, PDU1 / PDU2, PGN by mask, source and destination filters, per-PGN supervision, a bounded receive loop |
| TP BAM | Multi-packet reassembly with sequence and timeout checks |
| Decode | Table-driven bit fields, J1939 Error / Not Available ranges, scaling, filtering, timeout behavior |
| DM1 | Lamp states and DTC list with SPN, FMI and occurrence count |
| Permit | Fail-safe interlocks from bus data, all configurable, with a reason code |
| Config | Default, limit and active sets; an invalid configuration never becomes active |
| Simulation and Tests | Every path reachable without hardware; tests run inside the PLC |

## 12. Design Decisions

| No | Decision | Reason | Section |
| --- | --- | --- | --- |
| 1 | Receive only (no Address Claim, no Request PGN, no TP CTS) | The superstructure only needs to listen; transmitting on a chassis bus needs the vehicle maker's approval | 6 |
| 2 | Source filter per PGN, not one global filter | On real chassis different ECUs send the PGNs (CCVS1 often not from the engine) | 5, 6 |
| 3 | Each frame processed on its own | TP BAM packets and bursts must not be lost | 7 |
| 4 | No CAN driver in the core, `I_CanPort` instead | Portable; the simulation is just another port | 2 |
| 5 | `xValid` FALSE after any timeout | The consumer stays safe whatever the timeout action is | 6 |
| 6 | Edit copy and apply, not in-place editing | The active configuration is never invalid | 6 |
| 7 | Integer index for message buffers and lists | The TP buffer, the message queue, the DTC list, the DM1 source list, the log ring and the FIFO of the simulated port are positions in data, not named objects; every named object (PGN, SPN, CAN byte, alarm, test, TP slot) keeps an enum index | 3 |
| 8 | Own test runner, no unit test library | No extra dependency; the project opens on a plain CODESYS installation | 10 |

## 13. Design Checks

- Engine speed 1,500 rpm = raw 12,000 = bytes 4-5 `16#E0 16#2E`.
- Vehicle speed 5.0 km/h = raw 1,280 = bytes 2-3 `16#00 16#05`.
- Coolant temperature 90 degC = raw 130 in byte 1.
- EEC1 from source 0 with priority 3 has the ID `16#0CF00400`; the same PGN with priority 6 (`16#18F00400`) matches too.
- TP.CM BAM to global: ID `16#1CECFF00`, PDU1 with destination 255, accepted with any own address.
- DM1 with three DTCs: 2 + 3 x 4 = 14 bytes, 2 TP.DT packets.

## 14. Commissioning Checks on a Real Chassis

1. Record the bus with a CAN logger and read the real source addresses and rates of the five PGNs.
2. Set the bitrate, source filters and timeouts in the configuration from that recording.
3. Confirm the park brake and PTO signals on the chassis documentation; some chassis send them in other PGNs.
4. Check every permit block reason on the vehicle, with the wheels blocked.
5. Set `GVL_Sim.g_xSimEnable` to FALSE and install the target's `I_CanPort` adapter.

This project is not a safety design. A superstructure interlock that protects people belongs in a safety-rated chain; this permit is an operational interlock and does not replace a risk assessment.
