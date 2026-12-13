(*==============================================================================
	Name		: ST_CanFrame
	Brief		: One CAN Frame With Identifier, Length and Data
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// One CAN Frame With Identifier, Length and Data

TYPE ST_CanFrame :
STRUCT
	
	udiId		: UDINT;		// CAN Identifier (11 or 29 Bit)
	xExtended	: BOOL;			// 29-Bit Identifier
	usiDlc		: USINT;		// Data Length Code (0 to 8)
	abData		: AR_CanData;	// Data Bytes 1 to 8 (J1939 Byte Numbering)
	
END_STRUCT
END_TYPE
