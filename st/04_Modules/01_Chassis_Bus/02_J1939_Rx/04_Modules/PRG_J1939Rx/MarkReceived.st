(*==============================================================================
	Name		: MarkReceived
	Brief		: Mark A Parameter Group As Received In This Cycle
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Mark A Parameter Group As Received In This Cycle

METHOD PRIVATE MarkReceived

VAR_INPUT
	
	i_ePgn	: EN_PgnIdx;	// Parameter Group
	i_usiSa	: USINT;		// Source Address of the Frame
	
END_VAR


// --- Receive Data ---

GVL_J1939Rx.g_astPgnRx[i_ePgn].usiSa		:= i_usiSa;
GVL_J1939Rx.g_astPgnRx[i_ePgn].xNewData		:= TRUE;
GVL_J1939Rx.g_astPgnRx[i_ePgn].udiRxCount	:= GVL_J1939Rx.g_astPgnRx[i_ePgn].udiRxCount + UDINT#1;
