(*==============================================================================
	Name		: FB_CanPortSim
	Brief		: Simulated CAN Port Over A Ring Buffer
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Simulated CAN Port Over A Ring Buffer

(*
	The Simulation Writes Frames With InjectFrame, the Receive Path Reads Them With ReadFrame.
	Bus Off Clears the Buffer and Blocks Reading and Writing.
*)

FUNCTION_BLOCK FB_CanPortSim IMPLEMENTS I_CanPort

VAR_INPUT
	
	i_xBusOff	: BOOL;	// Bus Off Injection (From GVL_Sim)
	
END_VAR

VAR_OUTPUT
	
	o_uiPending		: UINT;		// Frames Waiting In the Buffer
	o_udiDropped	: UDINT;	// Injected Frames Lost (Buffer Full, Closed or Bus Off)
	o_udiTxCount	: UDINT;	// Frames Written by the Receive Side (Not Used by the Simulated Chassis)
	
END_VAR

VAR
	
	l_astBuf	: ARRAY[1..GVL_J1939Const.c_uiSimRxCapacity] OF ST_CanFrame;	// Ring Buffer
	l_uiRead	: UINT := 1;													// Next Read Position
	l_uiWrite	: UINT := 1;													// Next Write Position
	l_uiCount	: UINT;															// Frames In the Buffer
	l_xOpen		: BOOL;															// Port Opened
	l_eBitrate	: EN_CanBitrate := EN_CanBitrate.Kbit250;						// Bitrate Given to Open
	
END_VAR


// --- Bus Off ---

IF i_xBusOff THEN
	
	l_uiCount	:= UINT#0;
	l_uiRead	:= l_uiWrite;
	
END_IF

o_uiPending := l_uiCount;
