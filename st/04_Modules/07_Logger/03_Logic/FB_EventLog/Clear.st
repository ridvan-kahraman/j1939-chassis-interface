(*==============================================================================
	Name		: Clear
	Brief		: Empty the Log
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Empty the Log

METHOD Clear

VAR
	
	l_uiPos	: UINT;	// Entry Position
	
END_VAR


// --- Clear ---

FOR l_uiPos := UINT#1 TO GVL_J1939Const.c_uiLogCapacity DO
	
	l_astBuf[l_uiPos] := l_stEmpty;
	
END_FOR

l_uiHead		:= UINT#1;
l_uiCount		:= UINT#0;
l_xOverwritten	:= FALSE;
