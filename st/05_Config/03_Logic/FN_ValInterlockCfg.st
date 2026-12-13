(*==============================================================================
	Name		: FN_ValInterlockCfg
	Brief		: Check the Work Permit Conditions
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Check the Work Permit Conditions

FUNCTION FN_ValInterlockCfg : BOOL

VAR_INPUT
	
	i_stCfg	: ST_InterlockCfg;	// Permit Conditions
	
END_VAR


// --- Limits and Hysteresis ---

// Hysteresis Smaller Than the Limit; Two Rpm Hysteresis Bands Fit Into the Window
IF	(i_stCfg.rSpeedMaxKph > REAL#0.0)									AND
	(i_stCfg.rSpeedMaxKph <= GVL_ChassisIfCfgLim.c_stLim.rSpeedMaxLim)	AND
	(i_stCfg.rSpeedHystKph >= REAL#0.0)									AND
	(i_stCfg.rSpeedHystKph < i_stCfg.rSpeedMaxKph)						AND
	(i_stCfg.rRpmMin >= REAL#0.0)										AND
	(i_stCfg.rRpmMin < i_stCfg.rRpmMax)									AND
	(i_stCfg.rRpmMax <= GVL_ChassisIfCfgLim.c_stLim.rRpmMaxLim)			AND
	(i_stCfg.rRpmHyst >= REAL#0.0)										AND
	(i_stCfg.rRpmHyst * REAL#2.0 < i_stCfg.rRpmMax - i_stCfg.rRpmMin)	THEN
	
	FN_ValInterlockCfg := TRUE;
	
ELSE
	
	FN_ValInterlockCfg := FALSE;
	
END_IF
