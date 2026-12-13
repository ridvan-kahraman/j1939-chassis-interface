(*==============================================================================
	Name		: HandleTpCm
	Brief		: Start A BAM Session on A TP.CM Broadcast Announce Message
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Start A BAM Session on A TP.CM Broadcast Announce Message

METHOD PRIVATE HandleTpCm

VAR
	
	l_uiSize		: UINT;			// Announced Message Size In Bytes
	l_usiPackets	: USINT;		// Announced Packet Count
	l_udiPgn		: UDINT;		// PGN of the Packed Message
	l_ePgn			: EN_PgnIdx;	// Parameter Group of the Packed Message
	l_eSlot			: EN_TpSlot;	// Session Slot of the Sender
	l_xStarted		: BOOL;			// Session Started
	l_xAccepted		: BOOL;			// Enabled and From An Accepted Source
	
END_VAR


// --- Read the Announcement ---

// Only BAM Is Handled; RTS / CTS Sessions Are Point to Point and Need A Reply
IF	(stFrame.abData[EN_CanByte.Byte1] = GVL_J1939Const.c_bTpCtrlBam)	AND
	(stFrame.usiDlc = USINT#8)											THEN
	
	l_uiSize		:= WORD_TO_UINT(SHL(BYTE_TO_WORD(stFrame.abData[EN_CanByte.Byte3]), 8) OR BYTE_TO_WORD(stFrame.abData[EN_CanByte.Byte2]));
	l_usiPackets	:= BYTE_TO_USINT(stFrame.abData[EN_CanByte.Byte4]);
	l_udiPgn		:= DWORD_TO_UDINT(SHL(BYTE_TO_DWORD(stFrame.abData[EN_CanByte.Byte8]), 16) OR SHL(BYTE_TO_DWORD(stFrame.abData[EN_CanByte.Byte7]), 8) OR BYTE_TO_DWORD(stFrame.abData[EN_CanByte.Byte6]));
	
	l_ePgn := FindPgn(
		i_udiPgn	:= l_udiPgn);
	
	l_xStarted := FALSE;
	
	// --- Start the Session ---
	
	l_xAccepted := PgnAccepted(
		i_ePgn	:= l_ePgn,
		i_usiSa	:= stId.usiSa);
	
	IF l_xAccepted THEN
		
		// A New BAM From the Same Sender Restarts Its Session
		l_eSlot := FindSlot(
			i_usiSa			:= stId.usiSa,
			i_xFreeAllowed	:= TRUE);
		
		IF l_eSlot <> EN_TpSlot.None THEN
			
			l_xStarted := afbTp[l_eSlot].Start(
				i_usiSa			:= stId.usiSa,
				i_udiPgn		:= l_udiPgn,
				i_uiSize		:= l_uiSize,
				i_usiPackets	:= l_usiPackets);
			
		END_IF
		
	END_IF
	
	IF NOT l_xStarted THEN
		
		GVL_J1939Rx.g_stRxDiag.udiTpRejectCount := GVL_J1939Rx.g_stRxDiag.udiTpRejectCount + UDINT#1;
		
	END_IF
	
END_IF
