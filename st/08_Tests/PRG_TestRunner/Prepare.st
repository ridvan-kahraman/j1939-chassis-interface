(*==============================================================================
	Name		: Prepare
	Brief		: Clear the Faults, Set Manual Values and Apply the Configuration of A Scenario
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Clear the Faults, Set Manual Values and Apply the Configuration of A Scenario

METHOD PRIVATE Prepare

VAR_INPUT
	
	i_eTest	: EN_TestId;	// Scenario
	
END_VAR


// --- Simulation Baseline ---

// Parked, 1500 (rpm), PTO Off: the Default Permit Is Given
GVL_Sim.g_stSimFault		:= stNoFault;
GVL_Sim.g_xProfileRun		:= FALSE;
GVL_Sim.g_rSpeedManual		:= REAL#0.0;
GVL_Sim.g_rRpmManual		:= REAL#1500.0;
GVL_Sim.g_xParkBrakeManual	:= TRUE;
GVL_Sim.g_usiPtoManual		:= USINT#0;



// --- Test Configuration ---

stTestCfg := GVL_ChassisIfCfgDflt.c_stCfg;

IF i_eTest = EN_TestId.TimeoutUseDefault THEN
	
	stTestCfg.astPgn[EN_PgnIdx.Eec1].eTimeoutAction		:= EN_TimeoutAction.UseDefault;
	stTestCfg.astSpn[EN_SpnIdx.EngineSpeed].rDefault	:= REAL#650.0;
	
ELSIF i_eTest = EN_TestId.TimeoutSetInvalid THEN
	
	stTestCfg.astPgn[EN_PgnIdx.Eec1].eTimeoutAction := EN_TimeoutAction.SetInvalid;
	
END_IF

GVL_Cfg.g_stEdit			:= stTestCfg;
GVL_Hmi.g_stCmd.xApplyCfg	:= TRUE;
tPhaseTime					:= T#800MS;
