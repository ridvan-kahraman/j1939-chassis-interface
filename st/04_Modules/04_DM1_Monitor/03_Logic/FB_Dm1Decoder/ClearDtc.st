(*==============================================================================
	Name		: ClearDtc
	Brief		: Remove One DTC From the List
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Remove One DTC From the List

METHOD PRIVATE ClearDtc

VAR_INPUT
	
	i_usiDtc	: USINT;	// DTC Position
	
END_VAR


// --- Report and Clear ---

IF i_xLogEnable THEN
	
	GVL_Log.g_fbLog.AddEvent(
		i_eEvent	:= EN_LogEvent.DtcCleared,
		i_ePgn		:= EN_PgnIdx.Dm1,
		i_usiSa		:= o_astDtc[i_usiDtc].usiSa,
		i_udiSpn	:= o_astDtc[i_usiDtc].udiSpn,
		i_usiFmi	:= o_astDtc[i_usiDtc].usiFmi);
	
END_IF

o_astDtc[i_usiDtc]	:= l_stDtcEmpty;
l_axSeen[i_usiDtc]	:= FALSE;
