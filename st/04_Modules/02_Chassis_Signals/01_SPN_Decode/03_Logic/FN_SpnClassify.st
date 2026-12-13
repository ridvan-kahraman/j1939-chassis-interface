(*==============================================================================
	Name		: FN_SpnClassify
	Brief		: J1939 Value State of A Raw Bit Field: Valid, Error or Not Available
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// J1939 Value State of A Raw Bit Field: Valid, Error or Not Available

(*
	Fields Shorter Than 8 Bits: All Ones = Not Available, All Ones - 1 = Error.
	Byte Fields (8, 16, 24, 32 Bits): the Highest Byte Decides; 255 = Not Available, 254 = Error,
	251 to 253 = Reserved or Parameter Specific, Read As Error.
*)

FUNCTION FN_SpnClassify : EN_SpnState

VAR_INPUT
	
	i_udiRaw	: UDINT;	// Raw Bit Field
	i_usiBitLen	: USINT;	// Bit Length
	
END_VAR

VAR
	
	l_udiAllOnes	: UDINT;	// Field With Every Bit Set
	l_usiTopByte	: USINT;	// Highest Byte of A Byte Field
	
END_VAR


// --- Discrete Field ---

IF i_usiBitLen < USINT#8 THEN
	
	l_udiAllOnes := DWORD_TO_UDINT(SHR(DWORD#16#FFFFFFFF, USINT#32 - i_usiBitLen));
	
	IF i_udiRaw = l_udiAllOnes THEN
		
		FN_SpnClassify := EN_SpnState.NotAvailable;
		
	ELSIF i_udiRaw = l_udiAllOnes - UDINT#1 THEN
		
		FN_SpnClassify := EN_SpnState.Error;
		
	ELSE
		
		FN_SpnClassify := EN_SpnState.Valid;
		
	END_IF



// --- Byte Field ---
	
ELSE
	
	l_usiTopByte := DWORD_TO_USINT(SHR(UDINT_TO_DWORD(i_udiRaw), i_usiBitLen - USINT#8) AND DWORD#16#FF);
	
	IF l_usiTopByte = USINT#255 THEN
		
		FN_SpnClassify := EN_SpnState.NotAvailable;
		
	ELSIF l_usiTopByte >= USINT#251 THEN
		
		FN_SpnClassify := EN_SpnState.Error;
		
	ELSE
		
		FN_SpnClassify := EN_SpnState.Valid;
		
	END_IF
	
END_IF
