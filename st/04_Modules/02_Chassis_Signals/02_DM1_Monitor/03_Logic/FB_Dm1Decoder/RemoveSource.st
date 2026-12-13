(*==============================================================================
	Name		: RemoveSource
	Brief		: Remove A Source and All Its DTCs
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Remove A Source and All Its DTCs

METHOD PRIVATE RemoveSource

VAR_INPUT
	
	i_usiSrc	: USINT;	// Source Position
	
END_VAR

VAR
	
	l_usiPos	: USINT;	// DTC Position
	
END_VAR


// --- Clear the DTCs of the Source ---

FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
	
	IF	o_astDtc[l_usiPos].xUsed								AND
		(o_astDtc[l_usiPos].usiSa = l_astSrc[i_usiSrc].usiSa)	THEN
		
		ClearDtc(
			i_usiDtc	:= l_usiPos);
		
	END_IF
	
END_FOR

l_astSrc[i_usiSrc] := l_stSrcEmpty;
