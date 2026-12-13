(*==============================================================================
	Name		: EN_LogEvent
	Brief		: Events Written to the Event Log
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Events Written to the Event Log

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_LogEvent :
(
	
	None				:=	0,	// Empty Entry
	PgnTimeout			:=	1,	// Parameter Group Timed Out
	PgnRecovered		:=	2,	// Parameter Group Received Again After A Timeout
	DtcActive			:=	3,	// DTC Entered the Active List
	DtcCleared			:=	4,	// DTC Left the Active List
	PermitLost			:=	5,	// Work Permit Lost (With Block Reason)
	PermitGiven			:=	6,	// Work Permit Given
	BusOff				:=	7,	// CAN Port Not Ok
	TpAborted			:=	8,	// BAM Session Aborted
	CfgDefaultsLoaded	:=	9	// Active Configuration Invalid, Defaults Loaded
	
)USINT;
END_TYPE
