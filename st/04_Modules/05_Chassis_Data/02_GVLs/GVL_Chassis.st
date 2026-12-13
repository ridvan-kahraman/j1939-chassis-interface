(*==============================================================================
	Name		: GVL_Chassis
	Brief		: Chassis Signals, Diagnostics and Work Permit for the Superstructure
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Chassis Signals, Diagnostics and Work Permit for the Superstructure

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Signals
	g_stData	: ST_ChassisData;	// Named Chassis Signals
	
	// Diagnostics
	g_stDm1		: ST_Dm1Status;										// Combined DM1 Lamps and DTC Count
	g_astDtc	: ARRAY[1..GVL_J1939Const.c_usiDtcMax] OF ST_Dtc;	// Active DTC List
	
	// Work Permit
	g_xPermit	: BOOL;											// Superstructure May Work
	g_eBlock	: EN_PermitBlock := EN_PermitBlock.InvalidCfg;	// First Reason That Blocks the Permit
	
END_VAR
