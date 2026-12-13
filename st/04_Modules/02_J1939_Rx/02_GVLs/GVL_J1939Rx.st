(*==============================================================================
	Name		: GVL_J1939Rx
	Brief		: Received Parameter Groups, Message Queue and Receive Diagnostics
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Received Parameter Groups, Message Queue and Receive Diagnostics

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Parameter Groups
	g_astPgnRx	: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF ST_PgnRx;	// Payload and State Per Parameter Group
	
	// Multi-Byte Messages of This Cycle (Single-Frame DM1 and Reassembled BAM)
	g_astMsgQueue	: ARRAY[1..GVL_J1939Const.c_usiMsgQueueSize] OF ST_J1939Msg;	// Message Queue
	g_usiMsgCount	: USINT;														// Messages In the Queue
	
	// Diagnostics
	g_stRxDiag	: ST_RxDiag;	// Receive Path Diagnostics
	
END_VAR
