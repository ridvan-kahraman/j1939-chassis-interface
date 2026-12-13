(*==============================================================================
	Name		: FN_J1939ParseId
	Brief		: Split A 29-Bit Identifier Into Priority, PGN, Destination and Source
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Split A 29-Bit Identifier Into Priority, PGN, Destination and Source

(*
	PGN = (ID >> 8) AND 16#3FFFF. For PDU1 (PF < 240) the PS Byte Is the Destination and Is Cleared From the PGN.
	PDU2 Frames Are Broadcast, Their Destination Reads As 255.
*)

FUNCTION FN_J1939ParseId : ST_J1939Id

VAR_INPUT
	
	i_udiId	: UDINT;	// 29-Bit CAN Identifier
	
END_VAR

VAR
	
	l_dwId	: DWORD;	// Identifier As A Bit String
	l_dwPgn	: DWORD;	// PGN Bits Including the PS Byte
	
END_VAR


// --- Split the Identifier ---

l_dwId	:= UDINT_TO_DWORD(i_udiId);
l_dwPgn	:= SHR(l_dwId, 8) AND DWORD#16#3FFFF;

FN_J1939ParseId.usiPriority	:= DWORD_TO_USINT(SHR(l_dwId, 26) AND DWORD#16#7);
FN_J1939ParseId.usiPf		:= DWORD_TO_USINT(SHR(l_dwId, 16) AND DWORD#16#FF);
FN_J1939ParseId.usiPs		:= DWORD_TO_USINT(SHR(l_dwId, 8) AND DWORD#16#FF);
FN_J1939ParseId.usiSa		:= DWORD_TO_USINT(l_dwId AND DWORD#16#FF);
FN_J1939ParseId.xPdu1		:= FN_J1939ParseId.usiPf < USINT#240;



// --- PGN and Destination ---

IF FN_J1939ParseId.xPdu1 THEN
	
	// PDU1: PS Is the Destination, Not Part of the PGN
	FN_J1939ParseId.udiPgn	:= DWORD_TO_UDINT(l_dwPgn AND DWORD#16#3FF00);
	FN_J1939ParseId.usiDa	:= FN_J1939ParseId.usiPs;
	
ELSE
	
	// PDU2: PS Is the Group Extension, the Frame Is Broadcast
	FN_J1939ParseId.udiPgn	:= DWORD_TO_UDINT(l_dwPgn);
	FN_J1939ParseId.usiDa	:= GVL_J1939Const.c_usiGlobalAddr;
	
END_IF
