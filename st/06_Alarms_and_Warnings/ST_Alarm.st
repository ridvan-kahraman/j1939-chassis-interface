(*==============================================================================
	Name		: ST_Alarm
	Brief		: Runtime State of One Alarm
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Runtime State of One Alarm

TYPE ST_Alarm :
STRUCT
	
	xShown		: BOOL;	// Alarm In the List
	xUnacked	: BOOL;	// Not Acknowledged Yet
	
END_STRUCT
END_TYPE
