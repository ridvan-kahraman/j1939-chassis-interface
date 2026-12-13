(*==============================================================================
	Name		: EN_SpnKind
	Brief		: Signal Kind of A Suspect Parameter
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Signal Kind of A Suspect Parameter

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_SpnKind :
(
	
	Analog		:=	0,	// Measured Value, Filter Time Is A First-Order Time Constant
	Discrete	:=	1	// State Value, Filter Time Is A Stable Time
	
)USINT;
END_TYPE
