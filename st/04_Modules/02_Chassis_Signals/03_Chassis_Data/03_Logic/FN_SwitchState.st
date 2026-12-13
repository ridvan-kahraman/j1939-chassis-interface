(*==============================================================================
	Name		: FN_SwitchState
	Brief		: Two-State Switch From A Decoded Value
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Two-State Switch From A Decoded Value

FUNCTION FN_SwitchState : EN_SwitchState

VAR_INPUT
	
	i_stValue	: ST_SpnValue;	// Decoded Switch Value (0 = Off, 1 = On)
	
END_VAR


// --- Switch State ---

CASE i_stValue.eState OF
	
	EN_SpnState.Valid:
		
		IF i_stValue.rValue >= REAL#0.5 THEN
			
			FN_SwitchState := EN_SwitchState.On;
			
		ELSE
			
			FN_SwitchState := EN_SwitchState.Off;
			
		END_IF
		
	EN_SpnState.Error,
	EN_SpnState.OutOfRange,
	EN_SpnState.Timeout:
		
		FN_SwitchState := EN_SwitchState.Error;
	
ELSE
	
	// NoData, NotAvailable, Disabled
	FN_SwitchState := EN_SwitchState.NotAvailable;
	
END_CASE
