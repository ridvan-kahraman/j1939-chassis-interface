(*==============================================================================
	Name		: CombineLamp
	Brief		: One Lamp Over All Sources: On If Any Source Reports Lamp Lit
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// One Lamp Over All Sources: On If Any Source Reports Lamp Lit

METHOD PRIVATE CombineLamp : EN_LampState

VAR_INPUT
	
	i_usiShift	: USINT;	// Bit Position of the Lamp In the Lamp Byte
	
END_VAR

VAR
	
	l_usiPos	: USINT;	// Source Position
	l_usiBits	: USINT;	// Two Lamp Bits of the Source
	l_xAnyOn	: BOOL;		// One Source Reports Lamp Lit
	l_xAnyOff	: BOOL;		// One Source Reports Lamp Off
	
END_VAR


// --- Collect ---

l_xAnyOn	:= FALSE;
l_xAnyOff	:= FALSE;

FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDm1SrcMax DO
	
	IF l_astSrc[l_usiPos].xUsed THEN
		
		l_usiBits := BYTE_TO_USINT(SHR(l_astSrc[l_usiPos].bLamps, i_usiShift) AND BYTE#16#03);
		
		IF l_usiBits = USINT#1 THEN
			
			l_xAnyOn := TRUE;
			
		ELSIF l_usiBits = USINT#0 THEN
			
			l_xAnyOff := TRUE;
			
		END_IF
		
	END_IF
	
END_FOR



// --- Combined State ---

IF l_xAnyOn THEN
	
	CombineLamp := EN_LampState.On;
	
ELSIF l_xAnyOff THEN
	
	CombineLamp := EN_LampState.Off;
	
ELSE
	
	CombineLamp := EN_LampState.NotAvailable;
	
END_IF
