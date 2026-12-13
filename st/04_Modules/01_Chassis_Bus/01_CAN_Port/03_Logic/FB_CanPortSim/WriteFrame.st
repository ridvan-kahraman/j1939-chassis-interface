(*==============================================================================
	Name		: WriteFrame
	Brief		: Count A Frame Written by the Receive Side
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Count A Frame Written by the Receive Side

METHOD WriteFrame : BOOL

VAR_INPUT
	
	i_stFrame	: ST_CanFrame;	// Frame to Send
	
END_VAR


// --- Write ---

IF l_xOpen AND NOT i_xBusOff THEN
	
	o_udiTxCount	:= o_udiTxCount + UDINT#1;
	WriteFrame		:= TRUE;
	
ELSE
	
	WriteFrame := FALSE;
	
END_IF
