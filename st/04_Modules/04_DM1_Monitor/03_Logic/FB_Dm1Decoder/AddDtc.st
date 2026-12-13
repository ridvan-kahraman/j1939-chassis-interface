(*==============================================================================
	Name		: AddDtc
	Brief		: Add A DTC to the List or Update It
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Add A DTC to the List or Update It

METHOD PRIVATE AddDtc

VAR_INPUT
	
	i_usiSa		: USINT;	// Source Address
	i_udiSpn	: UDINT;	// Suspect Parameter Number
	i_usiFmi	: USINT;	// Failure Mode Identifier
	i_usiOc		: USINT;	// Occurrence Count
	i_xLegacyCm	: BOOL;		// Old SPN Conversion Method
	
END_VAR

VAR
	
	l_usiPos	: USINT;	// Search Position
	l_usiFound	: USINT;	// Position of the Same DTC (0 = New)
	l_usiFree	: USINT;	// First Free Position (0 = List Full)
	
END_VAR


// --- Search ---

l_usiFound	:= USINT#0;
l_usiFree	:= USINT#0;

FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
	
	IF o_astDtc[l_usiPos].xUsed THEN
		
		IF	(o_astDtc[l_usiPos].usiSa = i_usiSa)	AND
			(o_astDtc[l_usiPos].udiSpn = i_udiSpn)	AND
			(o_astDtc[l_usiPos].usiFmi = i_usiFmi)	THEN
			
			l_usiFound := l_usiPos;
			
		END_IF
		
	ELSIF l_usiFree = USINT#0 THEN
		
		l_usiFree := l_usiPos;
		
	END_IF
	
END_FOR



// --- Update or Add ---

IF l_usiFound > USINT#0 THEN
	
	o_astDtc[l_usiFound].usiOc		:= i_usiOc;
	o_astDtc[l_usiFound].xLegacyCm	:= i_xLegacyCm;
	l_axSeen[l_usiFound]			:= TRUE;
	
ELSIF l_usiFree > USINT#0 THEN
	
	o_astDtc[l_usiFree].xUsed		:= TRUE;
	o_astDtc[l_usiFree].usiSa		:= i_usiSa;
	o_astDtc[l_usiFree].udiSpn		:= i_udiSpn;
	o_astDtc[l_usiFree].usiFmi		:= i_usiFmi;
	o_astDtc[l_usiFree].usiOc		:= i_usiOc;
	o_astDtc[l_usiFree].xLegacyCm	:= i_xLegacyCm;
	l_axSeen[l_usiFree]				:= TRUE;
	
	IF i_xLogEnable THEN
		
		GVL_Log.g_fbLog.AddEvent(
			i_eEvent	:= EN_LogEvent.DtcActive,
			i_ePgn		:= EN_PgnIdx.Dm1,
			i_usiSa		:= i_usiSa,
			i_udiSpn	:= i_udiSpn,
			i_usiFmi	:= i_usiFmi);
		
	END_IF
	
ELSE
	
	l_xOverflow := TRUE;
	
END_IF
