(*==============================================================================
	Name		: ST_AlarmDef
	Brief		: Fixed Definition of One Alarm
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Fixed Definition of One Alarm

TYPE ST_AlarmDef :
STRUCT
	
	eClass		: EN_AlarmClass;	// Warning or Fault
	xLatching	: BOOL;				// Stays Until Acknowledged and the Cause Is Gone
	
END_STRUCT
END_TYPE
