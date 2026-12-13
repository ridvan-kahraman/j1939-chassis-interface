(*==============================================================================
	Name		: GVL_Log
	Brief		: Event Log Shared by All Layers
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Event Log Shared by All Layers

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Event Log
	g_fbLog	: FB_EventLog;	// Ring Buffer of Events
	
END_VAR
