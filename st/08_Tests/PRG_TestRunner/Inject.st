(*==============================================================================
	Name		: Inject
	Brief		: Set the Fault or Value of A Scenario and Its Wait Time
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Set the Fault or Value of A Scenario and Its Wait Time

METHOD PRIVATE Inject

VAR_INPUT
	
	i_eTest	: EN_TestId;	// Scenario
	
END_VAR


// --- Values Before the Injection ---

udiRejectBefore	:= GVL_J1939Rx.g_astPgnRx[EN_PgnIdx.Eec1].udiSaRejectCount;
xPermitBefore	:= GVL_Chassis.g_xPermit;
tPhaseTime		:= T#500MS;



// --- Injection ---

CASE i_eTest OF
	
	EN_TestId.SaFilterReject:
		
		GVL_Sim.g_stSimFault.xRogueSender := TRUE;
		
	EN_TestId.TimeoutHoldLast,
	EN_TestId.TimeoutUseDefault,
	EN_TestId.TimeoutSetInvalid:
		
		GVL_Sim.g_stSimFault.xDropEec1 := TRUE;
		
	EN_TestId.PermitSpeedHigh:
		
		GVL_Sim.g_rSpeedManual := REAL#10.0;
		
	EN_TestId.PermitParkBrake:
		
		// CCVS1 Every T#100MS Plus the T#200MS Stable Time
		GVL_Sim.g_xParkBrakeManual	:= FALSE;
		tPhaseTime					:= T#800MS;
		
	EN_TestId.PermitDataLost:
		
		// CCVS1 Timeout T#300MS
		GVL_Sim.g_stSimFault.xDropCcvs1	:= TRUE;
		tPhaseTime						:= T#1S;
		
	EN_TestId.CfgInvalidRejected:
		
		// Scale 0 Is Not Allowed
		GVL_Cfg.g_stEdit										:= PVL_ChassisIfCfg.g_stActive;
		GVL_Cfg.g_stEdit.astSpn[EN_SpnIdx.EngineSpeed].rScale	:= REAL#0.0;
		GVL_Hmi.g_stCmd.xApplyCfg								:= TRUE;
		tPhaseTime												:= T#100MS;
	
ELSE
	
	// Unknown Scenario: No Injection, Short Wait
	tPhaseTime := T#100MS;
	
END_CASE
