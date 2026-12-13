(*==============================================================================
	Name		: Set
	Brief		: Report the Cause of One Alarm (Every Cycle, Before the Body)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Report the Cause of One Alarm (Every Cycle, Before the Body)

METHOD Set

VAR_INPUT
	
	i_eId		: EN_AlarmId;	// Alarm Identifier
	i_xCause	: BOOL;			// Cause Present Now
	
END_VAR


// --- Raise the Alarm ---

IF i_eId <> EN_AlarmId.None THEN
	
	l_axCause[i_eId] := i_xCause;
	
	IF i_xCause AND NOT l_astAlarm[i_eId].xShown THEN
		
		l_astAlarm[i_eId].xShown	:= TRUE;
		l_astAlarm[i_eId].xUnacked	:= TRUE;
		
	END_IF
	
END_IF
