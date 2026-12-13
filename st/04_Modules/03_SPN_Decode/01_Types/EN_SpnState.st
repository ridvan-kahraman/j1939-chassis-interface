(*==============================================================================
	Name		: EN_SpnState
	Brief		: State of A Decoded Suspect Parameter
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// State of A Decoded Suspect Parameter

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_SpnState :
(
	
	NoData			:=	0,	// No Frame Received Yet
	Valid			:=	1,	// Value Valid
	NotAvailable	:=	2,	// Sender Reports Not Available
	Error			:=	3,	// Sender Reports An Error, Reserved Value or Short Frame
	OutOfRange		:=	4,	// Scaled Value Outside the Configured Range
	Timeout			:=	5,	// Parameter Group Timed Out
	Disabled		:=	6	// SPN or Parameter Group Disabled
	
)USINT;
END_TYPE
