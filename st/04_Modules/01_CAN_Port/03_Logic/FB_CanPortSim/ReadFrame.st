(*==============================================================================
	Name		: ReadFrame
	Brief		: Take the Oldest Frame From the Buffer (FALSE = Buffer Empty)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Take the Oldest Frame From the Buffer (FALSE = Buffer Empty)

METHOD ReadFrame : BOOL

VAR_IN_OUT
	
	io_stFrame	: ST_CanFrame;	// Received Frame
	
END_VAR


// --- Read ---

IF l_xOpen AND NOT i_xBusOff AND (l_uiCount > UINT#0) THEN
	
	io_stFrame	:= l_astBuf[l_uiRead];
	l_uiRead	:= l_uiRead MOD GVL_J1939Const.c_uiSimRxCapacity + UINT#1;
	l_uiCount	:= l_uiCount - UINT#1;
	ReadFrame	:= TRUE;
	
ELSE
	
	ReadFrame := FALSE;
	
END_IF
