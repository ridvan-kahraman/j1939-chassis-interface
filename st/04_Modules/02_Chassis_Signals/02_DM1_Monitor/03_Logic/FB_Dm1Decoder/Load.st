(*==============================================================================
	Name		: Load
	Brief		: Read One DM1 Message: Lamps of the Source and Its Active DTCs
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Read One DM1 Message: Lamps of the Source and Its Active DTCs

METHOD Load

VAR_INPUT
	
	i_usiSa		: USINT;											// Source Address of the Message
	i_uiLen		: UINT;												// Message Length In Bytes
	i_abData	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE;	// Message Bytes (J1939 Byte Numbering)
	
END_VAR

VAR
	
	l_usiSlot	: USINT;	// Source Position (0 = No Free Position)
	l_usiPos	: USINT;	// Search Position
	l_uiPos		: UINT;		// Byte Position of the DTC In Work
	l_udiSpn	: UDINT;	// Suspect Parameter Number
	l_usiFmi	: USINT;	// Failure Mode Identifier
	l_usiOc		: USINT;	// Occurrence Count
	l_xLegacyCm	: BOOL;		// Old SPN Conversion Method
	
END_VAR


// --- Source Position ---

l_usiSlot := USINT#0;

FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDm1SrcMax DO
	
	IF l_astSrc[l_usiPos].xUsed AND (l_astSrc[l_usiPos].usiSa = i_usiSa) THEN
		
		l_usiSlot := l_usiPos;
		EXIT;
		
	END_IF
	
END_FOR

IF l_usiSlot = USINT#0 THEN
	
	FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDm1SrcMax DO
		
		IF NOT l_astSrc[l_usiPos].xUsed THEN
			
			l_usiSlot := l_usiPos;
			EXIT;
			
		END_IF
		
	END_FOR
	
END_IF



// --- Lamps and DTCs ---

IF l_usiSlot = USINT#0 THEN
	
	// More Sources Than Positions
	l_xOverflow := TRUE;
	
ELSIF i_uiLen >= UINT#2 THEN
	
	l_astSrc[l_usiSlot].xUsed	:= TRUE;
	l_astSrc[l_usiSlot].usiSa	:= i_usiSa;
	l_astSrc[l_usiSlot].bLamps	:= i_abData[1];
	l_astSrc[l_usiSlot].tLastRx	:= TIME();
	
	FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
		
		l_axSeen[l_usiPos] := FALSE;
		
	END_FOR
	
	// Four Bytes Per DTC From Byte 3; Padding Bytes Behind the Last Full DTC Are Skipped
	l_uiPos := UINT#3;
	
	WHILE l_uiPos + UINT#3 <= i_uiLen DO
		
		l_udiSpn	:= DWORD_TO_UDINT(BYTE_TO_DWORD(i_abData[l_uiPos]) OR SHL(BYTE_TO_DWORD(i_abData[l_uiPos + UINT#1]), 8) OR SHL(SHR(BYTE_TO_DWORD(i_abData[l_uiPos + UINT#2]), 5), 16));
		l_usiFmi	:= BYTE_TO_USINT(i_abData[l_uiPos + UINT#2] AND BYTE#16#1F);
		l_xLegacyCm	:= (i_abData[l_uiPos + UINT#3] AND BYTE#16#80) <> BYTE#0;
		l_usiOc		:= BYTE_TO_USINT(i_abData[l_uiPos + UINT#3] AND BYTE#16#7F);
		
		// SPN 0 / FMI 0 and All Ones Mean No Active DTC
		IF	NOT ((l_udiSpn = UDINT#0) AND (l_usiFmi = USINT#0))			AND
			NOT ((l_udiSpn = UDINT#524287) AND (l_usiFmi = USINT#31))	THEN
			
			AddDtc(
				i_usiSa		:= i_usiSa,
				i_udiSpn	:= l_udiSpn,
				i_usiFmi	:= l_usiFmi,
				i_usiOc		:= l_usiOc,
				i_xLegacyCm	:= l_xLegacyCm);
			
		END_IF
		
		l_uiPos := l_uiPos + UINT#4;
		
	END_WHILE
	
	// DTCs of This Source Missing From the Message Are No Longer Active
	FOR l_usiPos := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
		
		IF	o_astDtc[l_usiPos].xUsed				AND
			(o_astDtc[l_usiPos].usiSa = i_usiSa)	AND
			NOT l_axSeen[l_usiPos]					THEN
			
			ClearDtc(
				i_usiDtc	:= l_usiPos);
			
		END_IF
		
	END_FOR
	
END_IF
