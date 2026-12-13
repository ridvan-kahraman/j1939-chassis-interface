(*==============================================================================
	Name		: FN_ValChassisIfCfg
	Brief		: Check the Whole Chassis Interface Configuration
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Check the Whole Chassis Interface Configuration

FUNCTION FN_ValChassisIfCfg : BOOL

VAR_INPUT
	
	i_stCfg	: ST_ChassisIfCfg;	// Configuration to Check
	
END_VAR

VAR
	
	l_xOk			: BOOL;			// Every Check Passed So Far
	l_xBitrateOk	: BOOL;			// Bitrate Is A Known Value
	l_ePgn			: EN_PgnIdx;	// Parameter Group Index
	l_ePgnOther		: EN_PgnIdx;	// Second Index for the Duplicate Check
	l_eSpn			: EN_SpnIdx;	// SPN Index
	
END_VAR


// --- Bus and Address ---

CASE i_stCfg.eBitrate OF
	
	EN_CanBitrate.Kbit250,
	EN_CanBitrate.Kbit500:
		
		l_xBitrateOk := TRUE;
	
ELSE
	
	l_xBitrateOk := FALSE;
	
END_CASE

// The DM1 Slot Must Carry the DM1 PGN, Because It Is Decoded As DM1
IF	l_xBitrateOk														AND
	(i_stCfg.usiOwnAddr <= GVL_ChassisIfCfgLim.c_stLim.usiOwnAddrMax)	AND
	(i_stCfg.astPgn[EN_PgnIdx.Dm1].udiPgn = GVL_J1939Const.c_udiPgnDm1)	AND
	(i_stCfg.stLog.uiBufSize >= UINT#1)									AND
	(i_stCfg.stLog.uiBufSize <= GVL_J1939Const.c_uiLogCapacity)			THEN
	
	l_xOk := FN_ValInterlockCfg(
		i_stCfg	:= i_stCfg.stInterlock);
	
ELSE
	
	l_xOk := FALSE;
	
END_IF



// --- Parameter Group Table ---

FOR l_ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	l_xOk := l_xOk AND FN_ValPgnCfg(i_stCfg := i_stCfg.astPgn[l_ePgn]);
	
	// Every PGN Only Once, Because the Lookup Takes the First Match
	FOR l_ePgnOther := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
		
		IF	(l_ePgnOther <> l_ePgn)													AND
			(i_stCfg.astPgn[l_ePgnOther].udiPgn = i_stCfg.astPgn[l_ePgn].udiPgn)	THEN
			
			l_xOk := FALSE;
			
		END_IF
		
	END_FOR
	
END_FOR



// --- SPN Table ---

FOR l_eSpn := EN_SpnIdx.EngineSpeed TO EN_SpnIdx.CoolantLevel DO
	
	l_xOk := l_xOk AND FN_ValSpnCfg(i_stCfg := i_stCfg.astSpn[l_eSpn]);
	
END_FOR

FN_ValChassisIfCfg := l_xOk;
