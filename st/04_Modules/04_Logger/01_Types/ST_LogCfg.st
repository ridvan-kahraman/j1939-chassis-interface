(*==============================================================================
	Name		: ST_LogCfg
	Brief		: Configuration of the Event Log
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Configuration of the Event Log

TYPE ST_LogCfg :
STRUCT
	
	uiBufSize		: UINT;											// Used Log Size (1 to Capacity)
	axLogPgn		: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF BOOL;	// Log Timeouts of These Parameter Groups
	xDm1History		: BOOL;											// Log DTCs Entering and Leaving the Active List
	xPermitHistory	: BOOL;											// Log Permit Changes
	
END_STRUCT
END_TYPE
