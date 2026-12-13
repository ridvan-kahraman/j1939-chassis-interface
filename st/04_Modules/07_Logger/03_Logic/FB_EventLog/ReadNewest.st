(*==============================================================================
	Name		: ReadNewest
	Brief		: Read An Entry by Age (1 = Newest; FALSE = No Such Entry)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Read An Entry by Age (1 = Newest; FALSE = No Such Entry)

METHOD ReadNewest : BOOL

VAR_INPUT
	
	i_uiAge	: UINT;	// Age of the Entry (1 = Newest)
	
END_VAR

VAR_IN_OUT
	
	io_stEntry	: ST_LogEntry;	// Entry Read
	
END_VAR

VAR
	
	l_iPos	: INT;	// Entry Position
	
END_VAR


// --- Read ---

IF (i_uiAge >= UINT#1) AND (i_uiAge <= l_uiCount) THEN
	
	// The Newest Entry Is Just Before the Write Position
	l_iPos := UINT_TO_INT(l_uiHead) - UINT_TO_INT(i_uiAge);
	
	IF l_iPos < INT#1 THEN
		
		l_iPos := l_iPos + UINT_TO_INT(l_uiSize);
		
	END_IF
	
	io_stEntry	:= l_astBuf[INT_TO_UINT(l_iPos)];
	ReadNewest	:= TRUE;
	
ELSE
	
	io_stEntry	:= l_stEmpty;
	ReadNewest	:= FALSE;
	
END_IF
