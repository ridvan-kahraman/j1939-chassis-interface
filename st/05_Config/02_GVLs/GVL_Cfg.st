(*==============================================================================
	Name		: GVL_Cfg
	Brief		: Edit Copy and Status of the Configuration
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Edit Copy and Status of the Configuration

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Edit Copy
	g_stEdit	: ST_ChassisIfCfg;	// Edit Copy, Becomes Active Only When Valid
	
	// Status
	g_xCfgValid			: BOOL;	// Active Configuration Valid
	g_xDefaultsLoaded	: BOOL;	// Defaults Loaded In This Cycle (Active Configuration Was Invalid)
	g_xApplyRejected	: BOOL;	// Last Apply Rejected, Edit Copy Invalid
	
END_VAR
