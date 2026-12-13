(*==============================================================================
	Name		: ST_PgnCfg
	Brief		: Configuration of One Received Parameter Group
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Configuration of One Received Parameter Group

TYPE ST_PgnCfg :
STRUCT
	
	xEnable			: BOOL;				// Receive This Parameter Group
	udiPgn			: UDINT;			// Parameter Group Number (0 to 16#3FFFF)
	xSaFilterEn		: BOOL;				// Accept Only the Source Address Below
	usiSa			: USINT;			// Accepted Source Address
	tTimeout		: TIME;				// Max Time Between Two Frames
	eTimeoutAction	: EN_TimeoutAction;	// SPN Values After A Timeout
	
END_STRUCT
END_TYPE
