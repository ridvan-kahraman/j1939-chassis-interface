(*==============================================================================
	Name		: EN_LampState
	Brief		: State of A DM1 Lamp
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// State of A DM1 Lamp

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_LampState :
(
	
	Off				:=	0,	// Lamp Off
	On				:=	1,	// Lamp Lit
	Reserved		:=	2,	// Reserved Value
	NotAvailable	:=	3	// Not Available
	
)USINT;
END_TYPE
