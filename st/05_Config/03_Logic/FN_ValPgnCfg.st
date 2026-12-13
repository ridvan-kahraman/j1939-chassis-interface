(*==============================================================================
	Name		: FN_ValPgnCfg
	Brief		: Check One Entry of the Parameter Group Table
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Check One Entry of the Parameter Group Table

FUNCTION FN_ValPgnCfg : BOOL

VAR_INPUT
	
	i_stCfg	: ST_PgnCfg;	// Parameter Group Entry
	
END_VAR

VAR
	
	l_xActionOk	: BOOL;	// Timeout Action Is A Known Value
	
END_VAR


// --- Timeout Action ---

CASE i_stCfg.eTimeoutAction OF
	
	EN_TimeoutAction.HoldLast,
	EN_TimeoutAction.UseDefault,
	EN_TimeoutAction.SetInvalid:
		
		l_xActionOk := TRUE;
	
ELSE
	
	l_xActionOk := FALSE;
	
END_CASE



// --- Entry Check ---

// PGN Inside 18 Bits and Not A Transport Protocol PGN, Source Address Not Null or Global, Timeout Inside the Window
IF	l_xActionOk														AND
	(i_stCfg.udiPgn <= GVL_ChassisIfCfgLim.c_stLim.udiPgnMax)		AND
	(i_stCfg.udiPgn <> GVL_J1939Const.c_udiPgnTpCm)					AND
	(i_stCfg.udiPgn <> GVL_J1939Const.c_udiPgnTpDt)					AND
	(i_stCfg.usiSa <= GVL_ChassisIfCfgLim.c_stLim.usiOwnAddrMax)	AND
	(i_stCfg.tTimeout >= GVL_ChassisIfCfgLim.c_stLim.tTimeoutMin)	AND
	(i_stCfg.tTimeout <= GVL_ChassisIfCfgLim.c_stLim.tTimeoutMax)	THEN
	
	FN_ValPgnCfg := TRUE;
	
ELSE
	
	FN_ValPgnCfg := FALSE;
	
END_IF
