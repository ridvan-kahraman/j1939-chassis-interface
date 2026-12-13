(*==============================================================================
	Name		: HandleSingle
	Brief		: Store A Single-Frame Parameter Group From the Table
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Store A Single-Frame Parameter Group From the Table

METHOD PRIVATE HandleSingle

VAR
	
	l_ePgn		: EN_PgnIdx;	// Parameter Group of the Frame
	l_xAccepted	: BOOL;			// Enabled and From An Accepted Source
	
END_VAR


// --- Table Lookup ---

l_ePgn := FindPgn(
	i_udiPgn	:= stId.udiPgn);

l_xAccepted := PgnAccepted(
	i_ePgn	:= l_ePgn,
	i_usiSa	:= stId.usiSa);

IF l_xAccepted THEN
	
	// --- Store the Payload ---
	
	GVL_J1939Rx.g_astPgnRx[l_ePgn].abData	:= stFrame.abData;
	GVL_J1939Rx.g_astPgnRx[l_ePgn].usiDlc	:= stFrame.usiDlc;
	MarkReceived(
		i_ePgn	:= l_ePgn,
		i_usiSa	:= stId.usiSa);
	
	// A Single-Frame DM1 Also Goes to the Message Queue
	IF l_ePgn = EN_PgnIdx.Dm1 THEN
		
		uiPos := UINT#0;
		
		FOR eByte := EN_CanByte.Byte1 TO EN_CanByte.Byte8 DO
			
			uiPos			:= uiPos + UINT#1;
			abMsgBuf[uiPos]	:= stFrame.abData[eByte];
			
		END_FOR
		
		QueueMsg(
			i_ePgn	:= l_ePgn,
			i_usiSa	:= stId.usiSa,
			i_uiLen	:= USINT_TO_UINT(stFrame.usiDlc),
			i_abSrc	:= abMsgBuf);
		
	END_IF
	
ELSIF l_ePgn <> EN_PgnIdx.None THEN
	
	// Known Parameter Group, Foreign or Disabled: Count Foreign Senders
	IF refCfg.astPgn[l_ePgn].xEnable THEN
		
		GVL_J1939Rx.g_astPgnRx[l_ePgn].udiSaRejectCount := GVL_J1939Rx.g_astPgnRx[l_ePgn].udiSaRejectCount + UDINT#1;
		
	END_IF
	
END_IF
