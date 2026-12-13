(*==============================================================================
	Name		: EN_PgnState
	Brief		: Receive State of A Parameter Group
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Receive State of A Parameter Group

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_PgnState :
(
	
	Disabled	:=	0,	// Disabled In the Configuration
	WaitFirst	:=	1,	// Enabled, No Frame Received Yet
	Ok			:=	2,	// Received Within the Timeout
	Timeout		:=	3	// No Frame Within the Timeout
	
)USINT;
END_TYPE
