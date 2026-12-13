(*==============================================================================
	Name		: ST_HmiCmd
	Brief		: Operator Commands From the HMI Pages
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Operator Commands From the HMI Pages

TYPE ST_HmiCmd :
STRUCT
	
	xAck			: BOOL;	// Acknowledge Alarms (One Scan)
	xLoadDefaults	: BOOL;	// Copy Default Configuration Into the Edit Copy (One Scan)
	xApplyCfg		: BOOL;	// Validate and Apply the Edit Copy (One Scan)
	xClearLog		: BOOL;	// Clear the Event Log (One Scan)
	xRunTests		: BOOL;	// Start the Test Run (One Scan)
	
END_STRUCT
END_TYPE
