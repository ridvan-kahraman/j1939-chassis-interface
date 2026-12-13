(*==============================================================================
	Name		: PRG_HmiHeader
	Brief		: Permit State for the Top Bar of the HMI Pages
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Permit State for the Top Bar of the HMI Pages

PROGRAM PRG_HmiHeader

VAR
	
	// Permit State
	iMachine	: INT;	// Shown Permit State (0 Blocked, 1 Permitted)
	
END_VAR


// --- Permit State ---

IF GVL_Hmi.g_stStatus.xPermit THEN
	
	iMachine := INT#1;
	
ELSE
	
	iMachine := INT#0;
	
END_IF
