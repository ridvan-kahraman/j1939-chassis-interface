(*==============================================================================
	Name		: FN_PgnText
	Brief		: Short Name of A Parameter Group
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Short Name of A Parameter Group

FUNCTION FN_PgnText : STRING(10)

VAR_INPUT
	
	i_ePgn	: EN_PgnIdx;	// Parameter Group
	
END_VAR


// --- Name ---

CASE i_ePgn OF
	
	EN_PgnIdx.Eec1:
		
		FN_PgnText := 'EEC1';
		
	EN_PgnIdx.Ccvs1:
		
		FN_PgnText := 'CCVS1';
		
	EN_PgnIdx.Et1:
		
		FN_PgnText := 'ET1';
		
	EN_PgnIdx.Eflp1:
		
		FN_PgnText := 'EFL/P1';
		
	EN_PgnIdx.Dm1:
		
		FN_PgnText := 'DM1';
	
ELSE
	
	FN_PgnText := '';
	
END_CASE
