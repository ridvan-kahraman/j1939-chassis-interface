(*==============================================================================
	Name		: AddEvent
	Brief		: Write One Event With the Time Since Start
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Write One Event With the Time Since Start

METHOD AddEvent

VAR_INPUT
	
	i_eEvent	: EN_LogEvent;								// Event
	i_ePgn		: EN_PgnIdx := EN_PgnIdx.None;				// Parameter Group (None If Not Used)
	i_usiSa		: USINT := 0;								// Source Address (DTC Events)
	i_udiSpn	: UDINT := 0;								// Suspect Parameter Number (DTC Events)
	i_usiFmi	: USINT := 0;								// Failure Mode Identifier (DTC Events)
	i_eBlock	: EN_PermitBlock := EN_PermitBlock.None;	// Block Reason (PermitLost)
	
END_VAR


// --- Write the Entry ---

IF l_uiSize > UINT#0 THEN
	
	l_astBuf[l_uiHead].udiTimeMs	:= TIME_TO_UDINT(TIME() - l_tStart);
	l_astBuf[l_uiHead].eEvent		:= i_eEvent;
	l_astBuf[l_uiHead].ePgn			:= i_ePgn;
	l_astBuf[l_uiHead].usiSa		:= i_usiSa;
	l_astBuf[l_uiHead].udiSpn		:= i_udiSpn;
	l_astBuf[l_uiHead].usiFmi		:= i_usiFmi;
	l_astBuf[l_uiHead].eBlock		:= i_eBlock;
	
	l_uiHead := l_uiHead MOD l_uiSize + UINT#1;
	
	IF l_uiCount < l_uiSize THEN
		
		l_uiCount := l_uiCount + UINT#1;
		
	ELSE
		
		l_xOverwritten := TRUE;
		
	END_IF
	
END_IF
