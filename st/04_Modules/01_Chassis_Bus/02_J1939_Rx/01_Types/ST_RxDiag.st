(*==============================================================================
	Name		: ST_RxDiag
	Brief		: Receive Path Diagnostics
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Receive Path Diagnostics

TYPE ST_RxDiag :
STRUCT
	
	xBusOk				: BOOL;		// Port Open and Not Bus Off
	xRxBacklog			: BOOL;		// Frame Limit Per Cycle Reached
	uiFramesLastCycle	: UINT;		// Frames Read In the Last Cycle
	udiFramesTotal		: UDINT;	// Frames Read Since Start
	udiTpAbortCount		: UDINT;	// Aborted BAM Sessions Since Start
	udiTpRejectCount	: UDINT;	// BAM Announcements Rejected (Size, Filter or No Free Slot)
	udiQueueOverflow	: UDINT;	// Messages Lost Because the Message Queue Was Full
	xTpAbortEvent		: BOOL;		// A BAM Session Was Aborted In This Cycle
	
END_STRUCT
END_TYPE
