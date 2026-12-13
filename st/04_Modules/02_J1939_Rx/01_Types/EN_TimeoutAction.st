(*==============================================================================
	Name		: EN_TimeoutAction
	Brief		: Value Behavior of the SPNs After A Parameter Group Timeout
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Value Behavior of the SPNs After A Parameter Group Timeout

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TimeoutAction :
(
	
	HoldLast	:=	0,	// Keep the Last Value, Not Valid
	UseDefault	:=	1,	// Use the SPN Default Value, Not Valid
	SetInvalid	:=	2	// Value 0, Not Valid
	
)USINT;
END_TYPE
