(*==============================================================================
	Name		: EN_TpState
	Brief		: State of A Transport Protocol BAM Session
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// State of A Transport Protocol BAM Session

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TpState :
(
	
	Idle		:=	0,	// No Session
	Receiving	:=	1,	// Announced by TP.CM, Data Packets Arriving
	Complete	:=	2,	// All Packets Received, Buffer Ready
	Aborted		:=	3	// Sequence Error or Packet Timeout
	
)USINT;
END_TYPE
