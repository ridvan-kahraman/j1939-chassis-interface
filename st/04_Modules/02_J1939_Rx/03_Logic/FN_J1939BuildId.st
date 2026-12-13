(*==============================================================================
	Name		: FN_J1939BuildId
	Brief		: Build A 29-Bit Identifier From Priority, PGN, Destination and Source
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Build A 29-Bit Identifier From Priority, PGN, Destination and Source

FUNCTION FN_J1939BuildId : UDINT

VAR_INPUT
	
	i_usiPriority	: USINT;		// Priority (0 to 7)
	i_udiPgn		: UDINT;		// Parameter Group Number
	i_usiDa			: USINT := 255;	// Destination Address (Used Only for PDU1)
	i_usiSa			: USINT;		// Source Address
	
END_VAR

VAR
	
	l_dwPgn	: DWORD;	// PGN Bits Including the PS Byte
	l_dwId	: DWORD;	// Identifier As A Bit String
	
END_VAR


// --- PGN Bits ---

l_dwPgn := UDINT_TO_DWORD(i_udiPgn) AND DWORD#16#3FFFF;

// PDU1: Put the Destination Into the PS Byte
IF DWORD_TO_USINT(SHR(l_dwPgn, 8) AND DWORD#16#FF) < USINT#240 THEN
	
	l_dwPgn := (l_dwPgn AND DWORD#16#3FF00) OR USINT_TO_DWORD(i_usiDa);
	
END_IF



// --- Identifier ---

l_dwId			:= SHL(USINT_TO_DWORD(i_usiPriority) AND DWORD#16#7, 26) OR SHL(l_dwPgn, 8) OR USINT_TO_DWORD(i_usiSa);
FN_J1939BuildId	:= DWORD_TO_UDINT(l_dwId);
