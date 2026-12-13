(*==============================================================================
	Name		: GVL_Spn
	Brief		: Decoded Suspect Parameters
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Decoded Suspect Parameters

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Decoded Values
	g_astSpn	: ARRAY[EN_SpnIdx.EngineSpeed..EN_SpnIdx.CoolantLevel] OF ST_SpnValue;	// Value and State Per SPN
	
END_VAR
