(*==============================================================================
	Name		: ST_PgnRx
	Brief		: Received Payload and State of One Parameter Group
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Received Payload and State of One Parameter Group

TYPE ST_PgnRx :
STRUCT
	
	abData				: AR_CanData;	// Last Accepted Payload
	usiDlc				: USINT;		// Data Length Code of the Last Accepted Frame
	usiSa				: USINT;		// Source Address of the Last Accepted Frame
	xNewData			: BOOL;			// Frame Accepted In This Cycle
	eState				: EN_PgnState;	// Receive State
	udiRxCount			: UDINT;		// Accepted Frames Since Start
	udiSaRejectCount	: UDINT;		// Frames Rejected by the Source Filter
	
END_STRUCT
END_TYPE
