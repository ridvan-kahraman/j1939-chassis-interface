(*==============================================================================
	Name		: GVL_Hmi
	Brief		: Command and Status Data of the HMI Pages
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Command and Status Data of the HMI Pages

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// HMI Data
	g_stCmd		: ST_HmiCmd;	// Commands (Written by the HMI, Cleared by PRG_Hmi)
	g_stStatus	: ST_HmiStatus;	// Status (Written by PRG_Hmi)
	
END_VAR
