(*==============================================================================
	Name		: PRG_SpnDecode
	Brief		: Decode Every Suspect Parameter of the SPN Table
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Decode Every Suspect Parameter of the SPN Table

PROGRAM PRG_SpnDecode

VAR
	
	// Configuration and Decoders
	refCfg	: REFERENCE TO ST_ChassisIfCfg;											// Active Configuration
	afbSpn	: ARRAY[EN_SpnIdx.EngineSpeed..EN_SpnIdx.CoolantLevel] OF FB_SpnSignal;	// Decoder Per SPN
	eSpn	: EN_SpnIdx;															// SPN Index
	ePgn	: EN_PgnIdx;															// Parameter Group of the SPN
	
END_VAR


// --- Decode ---

refCfg REF= PVL_ChassisIfCfg.g_stActive;

FOR eSpn := EN_SpnIdx.EngineSpeed TO EN_SpnIdx.CoolantLevel DO
	
	ePgn := refCfg.astSpn[eSpn].ePgn;
	
	// The Configuration Check Rejects None and DM1; Checked Again Before the Array Access
	IF (ePgn <> EN_PgnIdx.None) AND (ePgn <> EN_PgnIdx.Dm1) THEN
		
		afbSpn[eSpn](
			i_stCfg				:= refCfg.astSpn[eSpn],
			i_xPgnEnable		:= refCfg.astPgn[ePgn].xEnable,
			i_eTimeoutAction	:= refCfg.astPgn[ePgn].eTimeoutAction,
			i_ePgnState			:= GVL_J1939Rx.g_astPgnRx[ePgn].eState,
			i_xNewData			:= GVL_J1939Rx.g_astPgnRx[ePgn].xNewData,
			i_usiDlc			:= GVL_J1939Rx.g_astPgnRx[ePgn].usiDlc,
			i_abData			:= GVL_J1939Rx.g_astPgnRx[ePgn].abData);
		
	ELSE
		
		afbSpn[eSpn](
			i_stCfg			:= refCfg.astSpn[eSpn],
			i_xPgnEnable	:= FALSE);
		
	END_IF
	
	GVL_Spn.g_astSpn[eSpn] := afbSpn[eSpn].o_stValue;
	
END_FOR
