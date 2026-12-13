(*==============================================================================
	Name		: ST_SpnValue
	Brief		: Decoded Value and State of One Suspect Parameter
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Decoded Value and State of One Suspect Parameter

TYPE ST_SpnValue :
STRUCT
	
	rValue	: REAL;			// Scaled and Filtered Value
	udiRaw	: UDINT;		// Raw Bit Field of the Last Frame
	eState	: EN_SpnState;	// Value State
	xValid	: BOOL;			// Value Valid for Control
	
END_STRUCT
END_TYPE
