(*==============================================================================
	Name		: HandleTpDt
	Brief		: Add A TP.DT Packet to the Session of Its Sender
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Add A TP.DT Packet to the Session of Its Sender

METHOD PRIVATE HandleTpDt

VAR
	
	l_eSlot	: EN_TpSlot;	// Session Slot of the Sender
	
END_VAR


// --- Find the Session ---

l_eSlot := FindSlot(
	i_usiSa			:= stId.usiSa,
	i_xFreeAllowed	:= FALSE);

// Packets Without A Session Are Ignored
IF (l_eSlot <> EN_TpSlot.None) AND (stFrame.usiDlc = USINT#8) THEN
	
	afbTp[l_eSlot].AddData(
		i_abData	:= stFrame.abData);
	
	FinishSession(
		i_eSlot	:= l_eSlot);
	
END_IF
