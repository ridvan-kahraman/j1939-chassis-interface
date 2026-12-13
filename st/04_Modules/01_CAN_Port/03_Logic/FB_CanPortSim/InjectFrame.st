(*==============================================================================
	Name		: InjectFrame
	Brief		: Put A Frame From the Simulated Chassis Into the Buffer
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Put A Frame From the Simulated Chassis Into the Buffer

METHOD InjectFrame : BOOL

VAR_INPUT
	
	i_stFrame	: ST_CanFrame;	// Frame From the Simulated Chassis
	
END_VAR


// --- Inject ---

IF	l_xOpen											AND
	NOT i_xBusOff									AND
	(l_uiCount < GVL_J1939Const.c_uiSimRxCapacity)	THEN
	
	l_astBuf[l_uiWrite]	:= i_stFrame;
	l_uiWrite			:= l_uiWrite MOD GVL_J1939Const.c_uiSimRxCapacity + UINT#1;
	l_uiCount			:= l_uiCount + UINT#1;
	InjectFrame			:= TRUE;
	
ELSE
	
	o_udiDropped	:= o_udiDropped + UDINT#1;
	InjectFrame		:= FALSE;
	
END_IF
