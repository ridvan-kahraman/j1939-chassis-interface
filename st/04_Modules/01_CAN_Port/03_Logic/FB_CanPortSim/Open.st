(*==============================================================================
	Name		: Open
	Brief		: Open the Port With the Given Bitrate and Clear the Buffer
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Open the Port With the Given Bitrate and Clear the Buffer

METHOD Open : BOOL

VAR_INPUT
	
	i_eBitrate	: EN_CanBitrate;	// Bus Bitrate
	
END_VAR


// --- Open ---

l_eBitrate	:= i_eBitrate;
l_xOpen		:= TRUE;
l_uiCount	:= UINT#0;
l_uiRead	:= UINT#1;
l_uiWrite	:= UINT#1;
Open		:= TRUE;
