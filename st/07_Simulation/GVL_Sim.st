(*==============================================================================
	Name		: GVL_Sim
	Brief		: Simulation Switches, Manual Values and Fault Injection
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Simulation Switches, Manual Values and Fault Injection

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Simulation On / Off (Set to FALSE on A Real Controller)
	g_xSimEnable	: BOOL := TRUE;	// Simulated Chassis Feeds the Simulated Port
	g_xProfileRun	: BOOL := TRUE;	// Drive Profile Runs (FALSE = Manual Values Below)
	
	// Manual Values (Used While g_xProfileRun Is FALSE)
	g_rSpeedManual		: REAL;				// Vehicle Speed (km/h)
	g_rRpmManual		: REAL := 700.0;	// Engine Speed (rpm)
	g_xParkBrakeManual	: BOOL;				// Parking Brake Set
	g_usiPtoManual		: USINT;			// PTO Governor State (0 = Off)
	
	// Fault Injection
	g_stSimFault	: ST_SimFaultCmd;	// Fault Injection Switches
	
END_VAR
