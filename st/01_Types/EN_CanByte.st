(*==============================================================================
	Name		: EN_CanByte
	Brief		: Data Byte Numbers of A CAN Frame (J1939 Numbering)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Data Byte Numbers of A CAN Frame (J1939 Numbering)

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_CanByte :
(
	
	Byte1	:=	1,	// Data Byte 1
	Byte2	:=	2,	// Data Byte 2
	Byte3	:=	3,	// Data Byte 3
	Byte4	:=	4,	// Data Byte 4
	Byte5	:=	5,	// Data Byte 5
	Byte6	:=	6,	// Data Byte 6
	Byte7	:=	7,	// Data Byte 7
	Byte8	:=	8	// Data Byte 8
	
)USINT;
END_TYPE
