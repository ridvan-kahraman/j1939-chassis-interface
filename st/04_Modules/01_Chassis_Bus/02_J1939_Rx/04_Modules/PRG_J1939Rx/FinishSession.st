(*==============================================================================
	Name		: FinishSession
	Brief		: Hand Over A Complete Session or Count An Aborted One
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Hand Over A Complete Session or Count An Aborted One

METHOD PRIVATE FinishSession

VAR_INPUT
	
	i_eSlot	: EN_TpSlot;	// Session Slot
	
END_VAR

VAR
	
	l_ePgn	: EN_PgnIdx;	// Parameter Group of the Message
	
END_VAR


// --- Session End ---

IF afbTp[i_eSlot].o_eState = EN_TpState.Complete THEN
	
	l_ePgn := FindPgn(
		i_udiPgn	:= afbTp[i_eSlot].o_udiPgn);
	
	IF l_ePgn <> EN_PgnIdx.None THEN
		
		MarkReceived(
			i_ePgn	:= l_ePgn,
			i_usiSa	:= afbTp[i_eSlot].o_usiSa);
		
		QueueMsg(
			i_ePgn	:= l_ePgn,
			i_usiSa	:= afbTp[i_eSlot].o_usiSa,
			i_uiLen	:= afbTp[i_eSlot].o_uiLen,
			i_abSrc	:= afbTp[i_eSlot].o_abBuf);
		
	END_IF
	
	afbTp[i_eSlot].Release();
	
ELSIF afbTp[i_eSlot].o_eState = EN_TpState.Aborted THEN
	
	GVL_J1939Rx.g_stRxDiag.udiTpAbortCount	:= GVL_J1939Rx.g_stRxDiag.udiTpAbortCount + UDINT#1;
	GVL_J1939Rx.g_stRxDiag.xTpAbortEvent	:= TRUE;
	afbTp[i_eSlot].Release();
	
END_IF
