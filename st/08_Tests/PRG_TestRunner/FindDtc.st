(*==============================================================================
	Name		: FindDtc
	Brief		: DTC Present In the List of the DM1 Decoder Under Test
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// DTC Present In the List of the DM1 Decoder Under Test

METHOD PRIVATE FindDtc : BOOL

VAR_INPUT
	
	i_udiSpn	: UDINT;	// Suspect Parameter Number
	i_usiFmi	: USINT;	// Failure Mode Identifier
	
END_VAR

VAR
	
	l_usiPos	: USINT;	// DTC Position
	
END_VAR


// --- Search ---

FindDtc := FALSE;

FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
	
	IF	fbDm1Test.o_astDtc[l_usiPos].xUsed					AND
		(fbDm1Test.o_astDtc[l_usiPos].udiSpn = i_udiSpn)	AND
		(fbDm1Test.o_astDtc[l_usiPos].usiFmi = i_usiFmi)	THEN
		
		FindDtc := TRUE;
		
	END_IF
	
END_FOR
