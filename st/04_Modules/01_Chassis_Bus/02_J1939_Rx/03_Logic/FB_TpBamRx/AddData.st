(*==============================================================================
	Name		: AddData
	Brief		: Store the 7 Data Bytes of One TP.DT Packet
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Store the 7 Data Bytes of One TP.DT Packet

METHOD AddData

VAR_INPUT
	
	i_abData	: AR_CanData;	// TP.DT Payload (Byte 1 = Sequence Number)
	
END_VAR

VAR
	
	l_eByte	: EN_CanByte;	// Payload Byte
	l_uiPos	: UINT;			// Position In the Message Buffer
	
END_VAR


// --- Sequence Check ---

IF o_eState = EN_TpState.Receiving THEN
	
	IF BYTE_TO_USINT(i_abData[EN_CanByte.Byte1]) <> l_usiNextSeq THEN
		
		// Lost or Repeated Packet
		o_eState := EN_TpState.Aborted;
		
	ELSE
		
		// --- Copy the Data Bytes ---
		
		// Packet N Carries Message Bytes 7 * (N - 1) + 1 to 7 * N
		l_uiPos := (USINT_TO_UINT(l_usiNextSeq) - UINT#1) * UINT#7;
		
		FOR l_eByte := EN_CanByte.Byte2 TO EN_CanByte.Byte8 DO
			
			l_uiPos := l_uiPos + UINT#1;
			
			// Bytes Behind the Message End Are Padding
			IF l_uiPos <= o_uiLen THEN
				
				o_abBuf[l_uiPos] := i_abData[l_eByte];
				
			END_IF
			
		END_FOR
		
		l_xPacket := TRUE;
		
		IF l_usiNextSeq >= l_usiPackets THEN
			
			o_eState := EN_TpState.Complete;
			
		ELSE
			
			l_usiNextSeq := l_usiNextSeq + USINT#1;
			
		END_IF
		
	END_IF
	
END_IF
