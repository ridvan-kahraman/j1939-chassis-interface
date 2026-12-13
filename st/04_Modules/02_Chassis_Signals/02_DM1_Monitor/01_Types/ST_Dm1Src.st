(*==============================================================================
	Name		: ST_Dm1Src
	Brief		: DM1 Lamps of One Reporting ECU
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// DM1 Lamps of One Reporting ECU

TYPE ST_Dm1Src :
STRUCT
	
	xUsed	: BOOL;		// Slot In Use
	usiSa	: USINT;	// Source Address
	bLamps	: BYTE;		// Lamp Byte (DM1 Byte 1)
	tLastRx	: TIME;		// Time of the Last DM1 From This Source
	
END_STRUCT
END_TYPE
