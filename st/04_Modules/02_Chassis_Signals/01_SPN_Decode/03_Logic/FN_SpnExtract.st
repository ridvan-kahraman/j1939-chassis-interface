(*==============================================================================
	Name		: FN_SpnExtract
	Brief		: Unsigned Bit Field From the Payload (Intel Byte Order)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Unsigned Bit Field From the Payload (Intel Byte Order)

(*
	Start Bit 0 Is Byte 1 Bit 1: uiStartBit = (Byte - 1) * 8 + (Bit - 1).
	A Field Outside the 64 Payload Bits or Longer Than 32 Bits Returns 0.
*)

FUNCTION FN_SpnExtract : UDINT

VAR_INPUT
	
	i_abData		: AR_CanData;	// Payload Bytes
	i_uiStartBit	: UINT;			// Start Bit 0 to 63
	i_usiBitLen		: USINT;		// Bit Length 1 to 32
	
END_VAR

VAR
	
	l_lwFrame	: LWORD;		// Payload As One 64-Bit String (Byte 1 = Lowest Byte)
	l_lwMask	: LWORD;		// Mask With i_usiBitLen Ones
	l_eByte		: EN_CanByte;	// Payload Byte
	l_uiShift	: UINT;			// Bit Position of the Byte In the String
	
END_VAR


// --- Payload As A 64-Bit String ---

l_lwFrame	:= LWORD#0;
l_uiShift	:= UINT#0;

FOR l_eByte := EN_CanByte.Byte1 TO EN_CanByte.Byte8 DO
	
	l_lwFrame	:= l_lwFrame OR SHL(BYTE_TO_LWORD(i_abData[l_eByte]), l_uiShift);
	l_uiShift	:= l_uiShift + UINT#8;
	
END_FOR



// --- Bit Field ---

IF	(i_usiBitLen >= USINT#1)								AND
	(i_usiBitLen <= USINT#32)								AND
	(i_uiStartBit + USINT_TO_UINT(i_usiBitLen) <= UINT#64)	THEN
	
	l_lwMask		:= SHR(LWORD#16#FFFFFFFFFFFFFFFF, UINT#64 - USINT_TO_UINT(i_usiBitLen));
	FN_SpnExtract	:= LWORD_TO_UDINT(SHR(l_lwFrame, i_uiStartBit) AND l_lwMask);
	
ELSE
	
	FN_SpnExtract := UDINT#0;
	
END_IF
