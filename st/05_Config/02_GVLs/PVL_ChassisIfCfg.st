(*==============================================================================
	Name		: PVL_ChassisIfCfg
	Brief		: Active Configuration of the Chassis Interface (Persistent)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Active Configuration of the Chassis Interface (Persistent)

{attribute 'qualified_only'}

VAR_GLOBAL PERSISTENT RETAIN
	
	// Active Configuration (Never Invalid After the First Cycle)
	g_stActive	: ST_ChassisIfCfg;	// Active Configuration
	
END_VAR
