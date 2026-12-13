(*==============================================================================
	Name		: ReadFrame
	Brief		: Take the Oldest Received Frame (FALSE = No Frame Waiting)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Take the Oldest Received Frame (FALSE = No Frame Waiting)

METHOD ReadFrame : BOOL

VAR_IN_OUT
	
	io_stFrame	: ST_CanFrame;	// Received Frame
	
END_VAR
