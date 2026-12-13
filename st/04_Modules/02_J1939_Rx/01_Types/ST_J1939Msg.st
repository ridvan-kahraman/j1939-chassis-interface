(*==============================================================================
	Name		: ST_J1939Msg
	Brief		: Complete Multi-Byte J1939 Message for the Decoders
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Complete Multi-Byte J1939 Message for the Decoders

TYPE ST_J1939Msg :
STRUCT
	
	ePgn	: EN_PgnIdx;										// Parameter Group of the Message
	usiSa	: USINT;											// Source Address
	uiLen	: UINT;												// Message Length In Bytes
	abData	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE;	// Message Bytes (J1939 Byte Numbering)
	
END_STRUCT
END_TYPE
