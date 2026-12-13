(*==============================================================================
	Name		: EN_PgnIdx
	Brief		: Index of the Received Parameter Groups
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Index of the Received Parameter Groups

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_PgnIdx :
(
	
	None	:=	0,	// No Parameter Group (Lookup Not Found)
	Eec1	:=	1,	// EEC1 Electronic Engine Controller 1 (PGN 61444)
	Ccvs1	:=	2,	// CCVS1 Cruise Control / Vehicle Speed 1 (PGN 65265)
	Et1		:=	3,	// ET1 Engine Temperature 1 (PGN 65262)
	Eflp1	:=	4,	// EFL/P1 Engine Fluid Level / Pressure 1 (PGN 65263)
	Dm1		:=	5	// DM1 Active Diagnostic Trouble Codes (PGN 65226)
	
)USINT;
END_TYPE
