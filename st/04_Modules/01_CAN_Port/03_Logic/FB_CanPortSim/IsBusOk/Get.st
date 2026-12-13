(*==============================================================================
	Name		: Get
	Brief		: Port Open and Not Bus Off
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Port Open and Not Bus Off

VAR
	
END_VAR


// --- Port State ---

IsBusOk := l_xOpen AND NOT i_xBusOff;
