(*==============================================================================
	Name		: Open
	Brief		: Open the Port With the Given Bitrate
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Open the Port With the Given Bitrate

METHOD Open : BOOL

VAR_INPUT
	
	i_eBitrate	: EN_CanBitrate;	// Bus Bitrate
	
END_VAR
