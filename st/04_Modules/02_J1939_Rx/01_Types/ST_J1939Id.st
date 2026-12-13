(*==============================================================================
	Name		: ST_J1939Id
	Brief		: Fields of A 29-Bit J1939 Identifier
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Fields of A 29-Bit J1939 Identifier

TYPE ST_J1939Id :
STRUCT
	
	usiPriority	: USINT;	// Priority (0 = Highest, 7 = Lowest)
	udiPgn		: UDINT;	// Parameter Group Number (Destination Cleared for PDU1)
	usiPf		: USINT;	// PDU Format
	usiPs		: USINT;	// PDU Specific (Destination or Group Extension)
	usiDa		: USINT;	// Destination Address (255 = Global, Also for PDU2)
	usiSa		: USINT;	// Source Address
	xPdu1		: BOOL;		// PDU1 Format (PF < 240, Destination Specific)
	
END_STRUCT
END_TYPE
