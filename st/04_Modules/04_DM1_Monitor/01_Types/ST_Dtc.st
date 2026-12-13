(*==============================================================================
	Name		: ST_Dtc
	Brief		: One Active Diagnostic Trouble Code
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// One Active Diagnostic Trouble Code

TYPE ST_Dtc :
STRUCT
	
	xUsed		: BOOL;		// Entry In Use
	usiSa		: USINT;	// Source Address of the Reporting ECU
	udiSpn		: UDINT;	// Suspect Parameter Number (19 Bit)
	usiFmi		: USINT;	// Failure Mode Identifier (0 to 31)
	usiOc		: USINT;	// Occurrence Count (0 to 126, 127 = Not Available)
	xLegacyCm	: BOOL;		// Old SPN Conversion Method, SPN Not Decoded
	
END_STRUCT
END_TYPE
