(*==============================================================================
	Name		: QueueMsg
	Brief		: Put A Multi-Byte Message Into the Queue of This Cycle
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Put A Multi-Byte Message Into the Queue of This Cycle

METHOD PRIVATE QueueMsg

VAR_INPUT
	
	i_ePgn	: EN_PgnIdx;										// Parameter Group of the Message
	i_usiSa	: USINT;											// Source Address
	i_uiLen	: UINT;												// Message Length In Bytes
	i_abSrc	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE;	// Message Bytes
	
END_VAR

VAR
	
	l_usiMsg	: USINT;	// Queue Position
	l_uiPos		: UINT;		// Byte Position
	
END_VAR


// --- Queue Entry ---

IF GVL_J1939Rx.g_usiMsgCount < GVL_J1939Const.c_usiMsgQueueSize THEN
	
	GVL_J1939Rx.g_usiMsgCount	:= GVL_J1939Rx.g_usiMsgCount + USINT#1;
	l_usiMsg					:= GVL_J1939Rx.g_usiMsgCount;
	
	GVL_J1939Rx.g_astMsgQueue[l_usiMsg].ePgn	:= i_ePgn;
	GVL_J1939Rx.g_astMsgQueue[l_usiMsg].usiSa	:= i_usiSa;
	GVL_J1939Rx.g_astMsgQueue[l_usiMsg].uiLen	:= MIN(i_uiLen, GVL_J1939Const.c_uiTpMaxBytes);
	
	FOR l_uiPos := UINT#1 TO GVL_J1939Rx.g_astMsgQueue[l_usiMsg].uiLen DO
		
		GVL_J1939Rx.g_astMsgQueue[l_usiMsg].abData[l_uiPos] := i_abSrc[l_uiPos];
		
	END_FOR
	
ELSE
	
	GVL_J1939Rx.g_stRxDiag.udiQueueOverflow := GVL_J1939Rx.g_stRxDiag.udiQueueOverflow + UDINT#1;
	
END_IF
