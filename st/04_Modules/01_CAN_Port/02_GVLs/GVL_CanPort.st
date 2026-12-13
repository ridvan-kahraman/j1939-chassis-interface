(*==============================================================================
	Name		: GVL_CanPort
	Brief		: CAN Port Used by the Receive Path
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// CAN Port Used by the Receive Path

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Ports
	g_fbSimPort	: FB_CanPortSim;		// Simulated Port, Fed by PRG_SimChassisEcu
	g_itfPort	: I_CanPort;			// Port Read by PRG_J1939Rx (Simulated Port or Target Adapter)
	
END_VAR
