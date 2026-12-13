(*==============================================================================
	Name		: ST_ChassisIfCfgLim
	Brief		: Validation Limits of the Chassis Interface Configuration
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Validation Limits of the Chassis Interface Configuration

TYPE ST_ChassisIfCfgLim :
STRUCT
	
	udiPgnMax		: UDINT;	// Highest Parameter Group Number
	usiOwnAddrMax	: USINT;	// Highest Own Address (254 Null, 255 Global)
	tTimeoutMin		: TIME;		// Shortest Parameter Group Timeout
	tTimeoutMax		: TIME;		// Longest Parameter Group Timeout
	uiFrameBits		: UINT;		// Bits In A Frame Payload
	usiBitLenMax	: USINT;	// Longest SPN Bit Field
	tFilterMax		: TIME;		// Longest SPN Filter Time
	rSpeedMaxLim	: REAL;		// Highest Configurable Speed Limit (km/h)
	rRpmMaxLim		: REAL;		// Highest Configurable Engine Speed (rpm)
	
END_STRUCT
END_TYPE
