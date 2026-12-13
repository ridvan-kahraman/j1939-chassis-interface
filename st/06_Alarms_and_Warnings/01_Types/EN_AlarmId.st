(*==============================================================================
	Name		: EN_AlarmId
	Brief		: Alarms of the Chassis Interface
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Alarms of the Chassis Interface

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_AlarmId :
(
	
	None			:=	0,	// No Alarm
	BusOff			:=	1,	// CAN Bus Off
	CfgInvalid		:=	2,	// Configuration Invalid (Defaults Loaded)
	Eec1Timeout		:=	3,	// EEC1 Timeout
	Ccvs1Timeout	:=	4,	// CCVS1 Timeout
	Et1Timeout		:=	5,	// ET1 Timeout
	Eflp1Timeout	:=	6,	// EFL/P1 Timeout
	Dm1Timeout		:=	7,	// DM1 Timeout
	RedStopLamp		:=	8,	// Chassis Red Stop Lamp Lit
	AmberLamp		:=	9,	// Chassis Amber Warning Lamp Lit
	TpAborted		:=	10,	// TP Session Aborted
	RxBacklog		:=	11	// Receive Backlog
	
)USINT;
END_TYPE
