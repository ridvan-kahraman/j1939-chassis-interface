(*==============================================================================
	Name		: FB_TpBamRx
	Brief		: Transport Protocol BAM Reassembly for One Sender
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Transport Protocol BAM Reassembly for One Sender

(*
	Start Is Called on A TP.CM BAM, AddData on Each TP.DT of the Same Sender.
	The Body Runs Once Per Cycle After the Frames and Aborts the Session When No Packet Arrives Within T1.
	Complete and Aborted Sessions Stay Until Release Is Called.
*)

FUNCTION_BLOCK FB_TpBamRx

VAR_OUTPUT
	
	o_eState	: EN_TpState;										// Session State
	o_usiSa		: USINT;											// Source Address of the Session
	o_udiPgn	: UDINT;											// PGN of the Packed Message
	o_uiLen		: UINT;												// Message Length In Bytes
	o_abBuf		: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE;	// Reassembled Message (J1939 Byte Numbering)
	
END_VAR

VAR
	
	l_usiPackets	: USINT;	// Packets Announced by TP.CM
	l_usiNextSeq	: USINT;	// Expected Sequence Number
	l_xPacket		: BOOL;		// Packet Received In This Cycle
	l_tonPacket		: TON;		// Gap Between Two Packets (T1)
	
END_VAR


// --- Packet Timeout ---

l_tonPacket(
	IN	:= (o_eState = EN_TpState.Receiving) AND NOT l_xPacket,
	PT	:= GVL_J1939Const.c_tTpPacketTimeout);

l_xPacket := FALSE;

IF l_tonPacket.Q THEN
	
	o_eState := EN_TpState.Aborted;
	
END_IF
