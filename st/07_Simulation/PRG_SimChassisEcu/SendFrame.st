(*==============================================================================
	Name		: SendFrame
	Brief		: Put the Payload Into the Simulated Port As One J1939 Frame
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Put the Payload Into the Simulated Port As One J1939 Frame

METHOD PRIVATE SendFrame

VAR_INPUT
	
	i_usiPriority	: USINT;	// Priority (0 to 7)
	i_udiPgn		: UDINT;	// Parameter Group Number
	i_usiSa			: USINT;	// Source Address
	
END_VAR

VAR
	
	l_stFrame	: ST_CanFrame;	// Frame to Inject
	l_xInjected	: BOOL;			// Frame Taken by the Port
	
END_VAR


// --- Frame ---

l_stFrame.udiId := FN_J1939BuildId(
	i_usiPriority	:= i_usiPriority,
	i_udiPgn		:= i_udiPgn,
	i_usiSa			:= i_usiSa);

l_stFrame.xExtended	:= TRUE;
l_stFrame.usiDlc	:= USINT#8;
l_stFrame.abData	:= abData;

l_xInjected := GVL_CanPort.g_fbSimPort.InjectFrame(
	i_stFrame	:= l_stFrame);
