(*==============================================================================
	Name		: EN_AlarmClass
	Brief		: Class of An Alarm
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Class of An Alarm

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_AlarmClass :
(
	
	Warning	:=	1,	// Warning, Superstructure May Continue
	Fault	:=	2	// Fault, Operator Action Needed
	
)USINT;
END_TYPE
