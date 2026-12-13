(*==============================================================================
	Name		: CheckScenario
	Brief		: Expected Reaction of A Scenario (TRUE = Passed)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Expected Reaction of A Scenario (TRUE = Passed)

METHOD PRIVATE CheckScenario : BOOL

VAR_INPUT
	
	i_eTest	: EN_TestId;	// Scenario
	
END_VAR

VAR
	
	l_stRpm	: ST_SpnValue;	// Engine Speed After the Injection
	
END_VAR


// --- Check ---

l_stRpm := GVL_Spn.g_astSpn[EN_SpnIdx.EngineSpeed];

CASE i_eTest OF
	
	EN_TestId.SaFilterReject:
		
		// Foreign Frames Counted, Engine Speed Still From Source 0
		CheckScenario := (GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Eec1].udiSaRejectCount > udiRejectBefore) AND l_stRpm.xValid AND (ABS(l_stRpm.rValue - REAL#1500.0) < REAL#0.5);
		
	EN_TestId.TimeoutHoldLast:
		
		CheckScenario := (l_stRpm.eState = EN_SpnState.Timeout) AND NOT l_stRpm.xValid AND (ABS(l_stRpm.rValue - REAL#1500.0) < REAL#0.5);
		
	EN_TestId.TimeoutUseDefault:
		
		CheckScenario := (l_stRpm.eState = EN_SpnState.Timeout) AND NOT l_stRpm.xValid AND (ABS(l_stRpm.rValue - REAL#650.0) < REAL#0.5);
		
	EN_TestId.TimeoutSetInvalid:
		
		CheckScenario := (l_stRpm.eState = EN_SpnState.Timeout) AND NOT l_stRpm.xValid AND (ABS(l_stRpm.rValue) < REAL#0.5);
		
	EN_TestId.PermitSpeedHigh:
		
		CheckScenario := xPermitBefore AND NOT GVL_Chassis.g_xPermit AND (GVL_Chassis.g_eBlock = EN_PermitBlock.SpeedHigh);
		
	EN_TestId.PermitParkBrake:
		
		CheckScenario := xPermitBefore AND NOT GVL_Chassis.g_xPermit AND (GVL_Chassis.g_eBlock = EN_PermitBlock.ParkBrakeNotSet);
		
	EN_TestId.PermitDataLost:
		
		CheckScenario := xPermitBefore AND NOT GVL_Chassis.g_xPermit AND (GVL_Chassis.g_eBlock = EN_PermitBlock.SpeedNotValid);
		
	EN_TestId.CfgInvalidRejected:
		
		// Rejected, and the Active Set Still Has the Default Scale
		CheckScenario := GVL_Cfg.g_xApplyRejected AND (ABS(PVL_ChassisIfCfg.g_stActive.astSpn[EN_SpnIdx.EngineSpeed].rScale - REAL#0.125) < REAL#0.0001);
	
ELSE
	
	CheckScenario := FALSE;
	
END_CASE
