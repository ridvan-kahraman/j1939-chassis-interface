(*==============================================================================
	Name		: EN_SwitchState
	Brief		: State of A Two-Bit Chassis Switch
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// State of A Two-Bit Chassis Switch

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_SwitchState :
(
	
	Off				:=	0,	// Switch Off, Not Set or Released
	On				:=	1,	// Switch Active, Set or Pressed
	Error			:=	2,	// Error, Timeout or Out of Range
	NotAvailable	:=	3	// Not Available, Disabled or No Data
	
)USINT;
END_TYPE
