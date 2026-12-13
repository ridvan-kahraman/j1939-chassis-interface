(*==============================================================================
	Name		: WriteFrame
	Brief		: Send One Frame (FALSE = Not Sent)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Send One Frame (FALSE = Not Sent)

METHOD WriteFrame : BOOL

VAR_INPUT
	
	i_stFrame	: ST_CanFrame;	// Frame to Send
	
END_VAR
