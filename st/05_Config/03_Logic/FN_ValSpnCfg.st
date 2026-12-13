(*==============================================================================
	Name		: FN_ValSpnCfg
	Brief		: Check One Entry of the SPN Table
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Check One Entry of the SPN Table

(*
	Bit Length 2 to 7 (Discrete States) or 8, 16, 24, 32 (Byte Fields, Start on A Byte Border).
	The Field Must Lie Inside the 64 Payload Bits.
*)

FUNCTION FN_ValSpnCfg : BOOL

VAR_INPUT
	
	i_stCfg	: ST_SpnCfg;	// SPN Entry
	
END_VAR

VAR
	
	l_xPgnOk	: BOOL;	// Carried by A Single-Frame Parameter Group of the Table
	l_xLenOk	: BOOL;	// Bit Length and Start Bit Fit Together
	l_xKindOk	: BOOL;	// Kind Is A Known Value
	
END_VAR


// --- Parameter Group ---

CASE i_stCfg.ePgn OF
	
	EN_PgnIdx.Eec1,
	EN_PgnIdx.Ccvs1,
	EN_PgnIdx.Et1,
	EN_PgnIdx.Eflp1:
		
		l_xPgnOk := TRUE;
	
ELSE
	
	// None or DM1 (DM1 Is Decoded As A Structure)
	l_xPgnOk := FALSE;
	
END_CASE



// --- Bit Field ---

CASE i_stCfg.usiBitLen OF
	
	USINT#2..USINT#7:
		
		l_xLenOk := TRUE;
		
	USINT#8,
	USINT#16,
	USINT#24,
	USINT#32:
		
		l_xLenOk := (i_stCfg.uiStartBit MOD UINT#8) = UINT#0;
	
ELSE
	
	l_xLenOk := FALSE;
	
END_CASE

CASE i_stCfg.eKind OF
	
	EN_SpnKind.Analog,
	EN_SpnKind.Discrete:
		
		l_xKindOk := TRUE;
	
ELSE
	
	l_xKindOk := FALSE;
	
END_CASE



// --- Entry Check ---

IF	l_xPgnOk																							AND
	l_xLenOk																							AND
	l_xKindOk																							AND
	(i_stCfg.usiBitLen <= GVL_ChassisIfCfgLim.c_stLim.usiBitLenMax)										AND
	(i_stCfg.uiStartBit + USINT_TO_UINT(i_stCfg.usiBitLen) <= GVL_ChassisIfCfgLim.c_stLim.uiFrameBits)	AND
	(i_stCfg.rScale <> REAL#0.0)																		AND
	(i_stCfg.rMin < i_stCfg.rMax)																		AND
	(i_stCfg.rDefault >= i_stCfg.rMin)																	AND
	(i_stCfg.rDefault <= i_stCfg.rMax)																	AND
	(i_stCfg.tFilter <= GVL_ChassisIfCfgLim.c_stLim.tFilterMax)											THEN
	
	FN_ValSpnCfg := TRUE;
	
ELSE
	
	FN_ValSpnCfg := FALSE;
	
END_IF
