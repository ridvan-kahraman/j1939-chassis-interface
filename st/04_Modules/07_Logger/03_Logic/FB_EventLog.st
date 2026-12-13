(*==============================================================================
	Name		: FB_EventLog
	Brief		: Ring Buffer of Events With Time Stamp
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Ring Buffer of Events With Time Stamp

(*
	The Body Runs Once Per Cycle Before Any Add; A Change of the Used Size Clears the Log.
	When the Log Is Full the Oldest Entry Is Overwritten.
*)

FUNCTION_BLOCK FB_EventLog

VAR_INPUT
	
	i_uiBufSize	: UINT;	// Used Size (1 to c_uiLogCapacity)
	
END_VAR

VAR
	
	l_astBuf		: ARRAY[1..GVL_J1939Const.c_uiLogCapacity] OF ST_LogEntry;	// Entries
	l_stEmpty		: ST_LogEntry;												// Empty Entry
	l_uiSize		: UINT;														// Active Size (0 = Not Set Yet)
	l_tStart		: TIME;														// System Time of the First Call
	l_uiHead		: UINT := 1;												// Next Write Position
	l_uiCount		: UINT;														// Entries In the Log
	l_xOverwritten	: BOOL;														// Oldest Entries Were Overwritten
	
END_VAR


// --- Start Time ---

// The System Time Does Not Begin at 0, So the First Call Is the Zero Point
IF l_uiSize = UINT#0 THEN
	
	l_tStart := TIME();
	
END_IF



// --- Used Size ---

IF LIMIT(UINT#1, i_uiBufSize, GVL_J1939Const.c_uiLogCapacity) <> l_uiSize THEN
	
	l_uiSize := LIMIT(UINT#1, i_uiBufSize, GVL_J1939Const.c_uiLogCapacity);
	Clear();
	
END_IF
