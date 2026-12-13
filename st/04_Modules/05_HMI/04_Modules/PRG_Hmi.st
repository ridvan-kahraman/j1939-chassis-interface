(*==============================================================================
	Name		: PRG_Hmi
	Brief		: Status for the HMI Pages and Clearing of the One-Scan Commands
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Status for the HMI Pages and Clearing of the One-Scan Commands

PROGRAM PRG_Hmi

VAR
	
	// Loop Variables
	ePgn	: EN_PgnIdx;	// Parameter Group Index
	usiRow	: USINT;		// Log Row
	xRead	: BOOL;			// Log Entry Present
	
END_VAR


// --- Chassis and Permit ---

GVL_Hmi.g_stStatus.stChassis	:= GVL_Chassis.g_stData;
GVL_Hmi.g_stStatus.xBusOk		:= GVL_J1939Rx.g_stRxDiag.xBusOk;
GVL_Hmi.g_stStatus.xPermit		:= GVL_Chassis.g_xPermit;
GVL_Hmi.g_stStatus.eBlock		:= GVL_Chassis.g_eBlock;

GVL_Hmi.g_stStatus.sBlock := FN_PermitBlockText(
	i_eBlock	:= GVL_Chassis.g_eBlock);

FOR ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	GVL_Hmi.g_stStatus.aePgnState[ePgn] := GVL_J1939Rx.g_astPgnRx[ePgn].eState;
	
END_FOR

// Values As Plain REAL for the Live Page
GVL_Hmi.g_stStatus.rEngineSpeed		:= GVL_Chassis.g_stData.stEngineSpeed.rValue;
GVL_Hmi.g_stStatus.rVehicleSpeed	:= GVL_Chassis.g_stData.stVehicleSpeed.rValue;
GVL_Hmi.g_stStatus.rCoolantTemp		:= GVL_Chassis.g_stData.stCoolantTemp.rValue;
GVL_Hmi.g_stStatus.rOilTemp			:= GVL_Chassis.g_stData.stOilTemp.rValue;
GVL_Hmi.g_stStatus.rOilPressure		:= GVL_Chassis.g_stData.stOilPressure.rValue;
GVL_Hmi.g_stStatus.rFuelPressure	:= GVL_Chassis.g_stData.stFuelPressure.rValue;
GVL_Hmi.g_stStatus.rCoolantLevel	:= GVL_Chassis.g_stData.stCoolantLevel.rValue;



// --- Diagnostics ---

GVL_Hmi.g_stStatus.stDm1			:= GVL_Chassis.g_stDm1;
GVL_Hmi.g_stStatus.astDtc			:= GVL_Chassis.g_astDtc;
GVL_Hmi.g_stStatus.uiLogCount		:= GVL_Log.g_fbLog.Count;
GVL_Hmi.g_stStatus.usiAlarmCount	:= GVL_Alarm.g_usiCount;
GVL_Hmi.g_stStatus.xAnyUnacked		:= GVL_Alarm.g_xAnyUnacked;

// Newest Entry In Row 1; Rows Without An Entry Are Emptied
FOR usiRow := USINT#1 TO GVL_J1939Const.c_usiLogViewSize DO
	
	xRead := GVL_Log.g_fbLog.ReadNewest(
		i_uiAge		:= USINT_TO_UINT(usiRow),
		io_stEntry	:= GVL_Hmi.g_stStatus.astLog[usiRow]);
	
	GVL_Hmi.g_stStatus.asLogText[usiRow] := FN_LogEventText(
		i_stEntry	:= GVL_Hmi.g_stStatus.astLog[usiRow]);
	
END_FOR



// --- Configuration, Simulation and Tests ---

GVL_Hmi.g_stStatus.xCfgValid		:= GVL_Cfg.g_xCfgValid;
GVL_Hmi.g_stStatus.xApplyRejected	:= GVL_Cfg.g_xApplyRejected;
GVL_Hmi.g_stStatus.xSimEnable		:= GVL_Sim.g_xSimEnable;
GVL_Hmi.g_stStatus.uiTestPassed		:= GVL_Test.g_uiPassed;
GVL_Hmi.g_stStatus.uiTestFailed		:= GVL_Test.g_uiFailed;



// --- Clear One-Scan Commands ---

GVL_Hmi.g_stCmd.xAck			:= FALSE;
GVL_Hmi.g_stCmd.xLoadDefaults	:= FALSE;
GVL_Hmi.g_stCmd.xApplyCfg		:= FALSE;
GVL_Hmi.g_stCmd.xClearLog		:= FALSE;
GVL_Hmi.g_stCmd.xRunTests		:= FALSE;
