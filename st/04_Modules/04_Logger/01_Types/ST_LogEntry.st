(*==============================================================================
	Name		: ST_LogEntry
	Brief		: One Event Log Entry
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// One Event Log Entry

TYPE ST_LogEntry :
STRUCT
	
	udiTimeMs	: UDINT;			// Time Since Start (ms)
	eEvent		: EN_LogEvent;		// Event
	ePgn		: EN_PgnIdx;		// Parameter Group (None If Not Used)
	usiSa		: USINT;			// Source Address (DTC Events)
	udiSpn		: UDINT;			// Suspect Parameter Number (DTC Events)
	usiFmi		: USINT;			// Failure Mode Identifier (DTC Events)
	eBlock		: EN_PermitBlock;	// Block Reason (PermitLost)
	
END_STRUCT
END_TYPE
