(*==============================================================================
	Name		: FindPgn
	Brief		: Look Up A PGN In the Parameter Group Table (None = Not In the Table)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Look Up A PGN In the Parameter Group Table (None = Not In the Table)

METHOD PRIVATE FindPgn : EN_PgnIdx

VAR_INPUT
	
	i_udiPgn	: UDINT;	// Parameter Group Number
	
END_VAR

VAR
	
	l_ePgn	: EN_PgnIdx;	// Table Index
	
END_VAR


// --- Table Lookup ---

FindPgn := EN_PgnIdx.None;

FOR l_ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	IF refCfg.astPgn[l_ePgn].udiPgn = i_udiPgn THEN
		
		FindPgn := l_ePgn;
		EXIT;
		
	END_IF
	
END_FOR
