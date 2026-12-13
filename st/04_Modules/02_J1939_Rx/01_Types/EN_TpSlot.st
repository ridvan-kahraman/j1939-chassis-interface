(*==============================================================================
	Name		: EN_TpSlot
	Brief		: Session Slots for Concurrent BAM Senders
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Session Slots for Concurrent BAM Senders

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TpSlot :
(
	
	None	:=	0,	// No Slot (Lookup Not Found)
	Slot1	:=	1,	// Session Slot 1
	Slot2	:=	2,	// Session Slot 2
	Slot3	:=	3,	// Session Slot 3
	Slot4	:=	4	// Session Slot 4
	
)USINT;
END_TYPE
