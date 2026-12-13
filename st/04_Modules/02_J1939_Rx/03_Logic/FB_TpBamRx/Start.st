(*==============================================================================
	Name		: Start
	Brief		: Begin A Session on A TP.CM BAM (FALSE = Size or Packet Count Not Accepted)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Begin A Session on A TP.CM BAM (FALSE = Size or Packet Count Not Accepted)

METHOD Start : BOOL

VAR_INPUT
	
	i_usiSa			: USINT;	// Source Address of the Sender
	i_udiPgn		: UDINT;	// PGN of the Packed Message
	i_uiSize		: UINT;		// Message Size In Bytes
	i_usiPackets	: USINT;	// Number of TP.DT Packets
	
END_VAR


// --- Check the Announcement ---

// 9 Bytes or More, Inside the Buffer, Packet Count Matches the Size (7 Bytes Per Packet)
IF	(i_uiSize >= UINT#9)											AND
	(i_uiSize <= GVL_J1939Const.c_uiTpMaxBytes)						AND
	(USINT_TO_UINT(i_usiPackets) = (i_uiSize + UINT#6) / UINT#7)	THEN
	
	o_eState		:= EN_TpState.Receiving;
	o_usiSa			:= i_usiSa;
	o_udiPgn		:= i_udiPgn;
	o_uiLen			:= i_uiSize;
	l_usiPackets	:= i_usiPackets;
	l_usiNextSeq	:= USINT#1;
	l_xPacket		:= TRUE;
	Start			:= TRUE;
	
ELSE
	
	Start := FALSE;
	
END_IF
