(*==============================================================================
	Name		: ST_ChassisIfCfg
	Brief		: Complete Configuration of the Chassis Interface
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Complete Configuration of the Chassis Interface

TYPE ST_ChassisIfCfg :
STRUCT
	
	eBitrate	: EN_CanBitrate;														// CAN Bus Bitrate
	usiOwnAddr	: USINT;																// Own Address for PDU1 Destination Filtering (0 to 253)
	astPgn		: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF ST_PgnCfg;					// Parameter Group Table
	astSpn		: ARRAY[EN_SpnIdx.EngineSpeed..EN_SpnIdx.CoolantLevel] OF ST_SpnCfg;	// SPN Table
	stInterlock	: ST_InterlockCfg;														// Work Permit Conditions
	stLog		: ST_LogCfg;															// Event Log Settings
	
END_STRUCT
END_TYPE
