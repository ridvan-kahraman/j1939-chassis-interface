(*==============================================================================
	Name		: PRG_HmiDiagnostics
	Brief		: Display Values for Visu_Diagnostics
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Display Values for Visu_Diagnostics

PROGRAM PRG_HmiDiagnostics

VAR
	
	// Display Values
	rAlarmCount	: REAL;	// Display Copy of GVL_Hmi.g_stStatus.usiAlarmCount
	rTestPassed	: REAL;	// Display Copy of GVL_Hmi.g_stStatus.uiTestPassed
	rTestFailed	: REAL;	// Display Copy of GVL_Hmi.g_stStatus.uiTestFailed
	
END_VAR


// --- Display Values ---

rAlarmCount	:= ANY_TO_REAL(GVL_Hmi.g_stStatus.usiAlarmCount);
rTestPassed	:= ANY_TO_REAL(GVL_Hmi.g_stStatus.uiTestPassed);
rTestFailed	:= ANY_TO_REAL(GVL_Hmi.g_stStatus.uiTestFailed);
