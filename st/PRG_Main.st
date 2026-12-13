(*==============================================================================
	Name		: PRG_Main
	Brief		: Call Order, Work Permit, Events and Alarms of the Chassis Interface
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Call Order, Work Permit, Events and Alarms of the Chassis Interface

(*
	MainTask, Cyclic 10 ms. Receive Side First, HMI Status Last.
	On A Real Controller the Target Adapter Sets GVL_CanPort.g_itfPort and GVL_Sim.g_xSimEnable Is FALSE.
*)

PROGRAM PRG_Main

VAR
	
	// Configuration
	refCfg	: REFERENCE TO ST_ChassisIfCfg;	// Active Configuration
	
	// Function Blocks
	fbDm1		: FB_Dm1Decoder;			// DM1 Lamps and DTC List
	fbPermit	: FB_SuperstructurePermit;	// Work Permit
	fbAlarm		: FB_AlarmManager;			// Alarm List
	
	// Event Detection
	ePgn			: EN_PgnIdx;											// Parameter Group Index
	usiMsg			: USINT;												// Message Queue Position
	aePgnStateLast	: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF EN_PgnState;	// Receive State of the Previous Cycle
	xBusOkLast		: BOOL := TRUE;											// Port State of the Previous Cycle
	xPermitLast		: BOOL;													// Permit of the Previous Cycle
	
END_VAR


// --- Tests and Configuration ---

// Test Runner First, So Its Commands Reach the Configuration In the Same Cycle
PRG_TestRunner();
PRG_CfgManager();

refCfg REF= PVL_ChassisIfCfg.g_stActive;



// --- Event Log ---

GVL_Log.g_fbLog(
	i_uiBufSize	:= refCfg.stLog.uiBufSize);

IF GVL_Hmi.g_stCmd.xClearLog THEN
	
	GVL_Log.g_fbLog.Clear();
	
END_IF

IF GVL_Cfg.g_xDefaultsLoaded THEN
	
	GVL_Log.g_fbLog.AddEvent(
		i_eEvent	:= EN_LogEvent.CfgDefaultsLoaded);
	
END_IF



// --- Simulation ---

IF GVL_Sim.g_xSimEnable THEN
	
	GVL_CanPort.g_itfPort := GVL_CanPort.g_fbSimPort;
	PRG_SimChassisEcu();
	
END_IF



// --- Receive and Decode ---

PRG_J1939Rx();
PRG_SpnDecode();

FOR usiMsg := USINT#1 TO GVL_J1939Rx.g_usiMsgCount DO
	
	IF GVL_J1939Rx.g_astMsgQueue[usiMsg].ePgn = EN_PgnIdx.Dm1 THEN
		
		fbDm1.Load(
			i_usiSa		:= GVL_J1939Rx.g_astMsgQueue[usiMsg].usiSa,
			i_uiLen		:= GVL_J1939Rx.g_astMsgQueue[usiMsg].uiLen,
			i_abData	:= GVL_J1939Rx.g_astMsgQueue[usiMsg].abData);
		
	END_IF
	
END_FOR

fbDm1(
	i_xEnable		:= refCfg.astPgn[EN_PgnIdx.Dm1].xEnable,
	i_tSrcTimeout	:= refCfg.astPgn[EN_PgnIdx.Dm1].tTimeout,
	i_xLogEnable	:= refCfg.stLog.xDm1History);

GVL_Chassis.g_stDm1		:= fbDm1.o_stStatus;
GVL_Chassis.g_astDtc	:= fbDm1.o_astDtc;

PRG_ChassisData();



// --- Work Permit ---

fbPermit(
	i_stCfg		:= refCfg.stInterlock,
	i_stData	:= GVL_Chassis.g_stData);

GVL_Chassis.g_xPermit	:= fbPermit.o_xPermit;
GVL_Chassis.g_eBlock	:= fbPermit.o_eBlock;



// --- Events ---

FOR ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	IF refCfg.stLog.axLogPgn[ePgn] THEN
		
		IF	(GVL_J1939Rx.g_astPgnRx[ePgn].eState = EN_PgnState.Timeout)	AND
			(aePgnStateLast[ePgn] <> EN_PgnState.Timeout)				THEN
			
			GVL_Log.g_fbLog.AddEvent(
				i_eEvent	:= EN_LogEvent.PgnTimeout,
				i_ePgn		:= ePgn);
			
		ELSIF	(GVL_J1939Rx.g_astPgnRx[ePgn].eState = EN_PgnState.Ok)	AND
				(aePgnStateLast[ePgn] = EN_PgnState.Timeout)			THEN
			
			GVL_Log.g_fbLog.AddEvent(
				i_eEvent	:= EN_LogEvent.PgnRecovered,
				i_ePgn		:= ePgn);
			
		END_IF
		
	END_IF
	
	aePgnStateLast[ePgn] := GVL_J1939Rx.g_astPgnRx[ePgn].eState;
	
END_FOR

IF xBusOkLast AND NOT GVL_J1939Rx.g_stRxDiag.xBusOk THEN
	
	GVL_Log.g_fbLog.AddEvent(
		i_eEvent	:= EN_LogEvent.BusOff);
	
END_IF

IF GVL_J1939Rx.g_stRxDiag.xTpAbortEvent THEN
	
	GVL_Log.g_fbLog.AddEvent(
		i_eEvent	:= EN_LogEvent.TpAborted);
	
END_IF

IF refCfg.stLog.xPermitHistory AND (GVL_Chassis.g_xPermit <> xPermitLast) THEN
	
	IF GVL_Chassis.g_xPermit THEN
		
		GVL_Log.g_fbLog.AddEvent(
			i_eEvent	:= EN_LogEvent.PermitGiven);
		
	ELSE
		
		GVL_Log.g_fbLog.AddEvent(
			i_eEvent	:= EN_LogEvent.PermitLost,
			i_eBlock	:= GVL_Chassis.g_eBlock);
		
	END_IF
	
END_IF

xBusOkLast	:= GVL_J1939Rx.g_stRxDiag.xBusOk;
xPermitLast	:= GVL_Chassis.g_xPermit;



// --- Alarms ---

fbAlarm.Set(
	i_eId		:= EN_AlarmId.BusOff,
	i_xCause	:= NOT GVL_J1939Rx.g_stRxDiag.xBusOk);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.CfgInvalid,
	i_xCause	:= GVL_Cfg.g_xDefaultsLoaded);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.Eec1Timeout,
	i_xCause	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Eec1].eState = EN_PgnState.Timeout);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.Ccvs1Timeout,
	i_xCause	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Ccvs1].eState = EN_PgnState.Timeout);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.Et1Timeout,
	i_xCause	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Et1].eState = EN_PgnState.Timeout);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.Eflp1Timeout,
	i_xCause	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Eflp1].eState = EN_PgnState.Timeout);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.Dm1Timeout,
	i_xCause	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Dm1].eState = EN_PgnState.Timeout);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.RedStopLamp,
	i_xCause	:= GVL_Chassis.g_stDm1.eRedStop = EN_LampState.On);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.AmberLamp,
	i_xCause	:= GVL_Chassis.g_stDm1.eAmber = EN_LampState.On);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.TpAborted,
	i_xCause	:= GVL_J1939Rx.g_stRxDiag.xTpAbortEvent);

fbAlarm.Set(
	i_eId		:= EN_AlarmId.RxBacklog,
	i_xCause	:= GVL_J1939Rx.g_stRxDiag.xRxBacklog);

fbAlarm(
	i_xAck	:= GVL_Hmi.g_stCmd.xAck);

GVL_Alarm.g_axShown		:= fbAlarm.o_axShown;
GVL_Alarm.g_usiCount	:= fbAlarm.o_usiCount;
GVL_Alarm.g_xAnyUnacked	:= fbAlarm.o_xAnyUnacked;
GVL_Alarm.g_xAnyFault	:= fbAlarm.o_xAnyFault;



// --- HMI ---

PRG_Hmi();
