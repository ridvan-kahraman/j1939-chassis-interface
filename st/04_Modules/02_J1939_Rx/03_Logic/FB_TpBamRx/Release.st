(*==============================================================================
	Name		: Release
	Brief		: Free the Session After the Message Was Taken or the Abort Was Counted
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Free the Session After the Message Was Taken or the Abort Was Counted

METHOD Release


// --- Free the Session ---

o_eState	:= EN_TpState.Idle;
l_xPacket	:= FALSE;
