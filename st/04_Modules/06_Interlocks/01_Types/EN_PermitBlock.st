(*==============================================================================
	Name		: EN_PermitBlock
	Brief		: Reason That Blocks the Superstructure Work Permit
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Reason That Blocks the Superstructure Work Permit

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_PermitBlock :
(
	
	None				:=	0,	// Permit Given
	InvalidCfg			:=	1,	// Interlock Configuration Invalid
	SpeedNotValid		:=	2,	// Vehicle Speed Not Valid
	SpeedHigh			:=	3,	// Vehicle Speed Above the Limit
	RpmNotValid			:=	4,	// Engine Speed Not Valid
	RpmLow				:=	5,	// Engine Speed Below the Window
	RpmHigh				:=	6,	// Engine Speed Above the Window
	ParkBrakeNotValid	:=	7,	// Parking Brake State Not Valid
	ParkBrakeNotSet		:=	8,	// Parking Brake Not Set
	PtoNotValid			:=	9,	// PTO Governor State Not Valid
	PtoNotActive		:=	10	// PTO Governor Not Active
	
)USINT;
END_TYPE
