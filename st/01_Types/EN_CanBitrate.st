(*==============================================================================
	Name		: EN_CanBitrate
	Brief		: CAN Bus Bitrate
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// CAN Bus Bitrate

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_CanBitrate :
(
	
	Kbit250	:=	250,	// Bit Rate 250 (kbit/s) for J1939-11 / J1939-15
	Kbit500	:=	500		// Bit Rate 500 (kbit/s) for J1939-14
	
)UINT;
END_TYPE
