(*==============================================================================
	Name		: PgnAccepted
	Brief		: Parameter Group In the Table, Enabled and From An Accepted Source
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Parameter Group In the Table, Enabled and From An Accepted Source

METHOD PRIVATE PgnAccepted : BOOL

VAR_INPUT
	
	i_ePgn	: EN_PgnIdx;	// Parameter Group (None = Not In the Table)
	i_usiSa	: USINT;		// Source Address of the Frame
	
END_VAR


// --- Enable and Source Filter ---

IF i_ePgn <> EN_PgnIdx.None THEN
	
	PgnAccepted := refCfg.astPgn[i_ePgn].xEnable AND (NOT refCfg.astPgn[i_ePgn].xSaFilterEn OR (refCfg.astPgn[i_ePgn].usiSa = i_usiSa));
	
ELSE
	
	PgnAccepted := FALSE;
	
END_IF
