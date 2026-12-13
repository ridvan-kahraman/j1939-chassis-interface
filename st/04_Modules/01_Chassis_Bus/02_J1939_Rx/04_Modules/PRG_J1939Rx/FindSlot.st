(*==============================================================================
	Name		: FindSlot
	Brief		: Find the Session Slot of A Sender, or A Free Slot (None = No Slot)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Find the Session Slot of A Sender, or A Free Slot (None = No Slot)

METHOD PRIVATE FindSlot : EN_TpSlot

VAR_INPUT
	
	i_usiSa			: USINT;	// Source Address of the Sender
	i_xFreeAllowed	: BOOL;		// A Free Slot May Be Returned (TP.CM), Not for TP.DT
	
END_VAR

VAR
	
	l_eSlot	: EN_TpSlot;	// Slot Index
	
END_VAR


// --- Running Session of the Sender ---

FindSlot := EN_TpSlot.None;

FOR l_eSlot := EN_TpSlot.Slot1 TO EN_TpSlot.Slot4 DO
	
	IF	(afbTp[l_eSlot].o_eState = EN_TpState.Receiving)	AND
		(afbTp[l_eSlot].o_usiSa = i_usiSa)					THEN
		
		FindSlot := l_eSlot;
		EXIT;
		
	END_IF
	
END_FOR



// --- Free Slot ---

IF (FindSlot = EN_TpSlot.None) AND i_xFreeAllowed THEN
	
	FOR l_eSlot := EN_TpSlot.Slot1 TO EN_TpSlot.Slot4 DO
		
		IF afbTp[l_eSlot].o_eState = EN_TpState.Idle THEN
			
			FindSlot := l_eSlot;
			EXIT;
			
		END_IF
		
	END_FOR
	
END_IF
