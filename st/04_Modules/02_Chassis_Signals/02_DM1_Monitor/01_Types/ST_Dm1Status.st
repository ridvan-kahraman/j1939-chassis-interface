(*==============================================================================
	Name		: ST_Dm1Status
	Brief		: Combined DM1 Lamps and DTC Count of All Sources
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Combined DM1 Lamps and DTC Count of All Sources

TYPE ST_Dm1Status :
STRUCT
	
	eMil		: EN_LampState;	// Malfunction Indicator Lamp
	eRedStop	: EN_LampState;	// Red Stop Lamp
	eAmber		: EN_LampState;	// Amber Warning Lamp
	eProtect	: EN_LampState;	// Protect Lamp
	usiDtcCount	: USINT;		// Active DTCs In the List
	usiSrcCount	: USINT;		// ECUs Reporting DM1
	xOverflow	: BOOL;			// DTC or Source List Full, Entries Lost
	
END_STRUCT
END_TYPE
