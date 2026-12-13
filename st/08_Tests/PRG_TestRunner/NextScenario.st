(*==============================================================================
	Name		: NextScenario
	Brief		: Scenario After the Given One (None = Last Scenario Done)
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Scenario After the Given One (None = Last Scenario Done)

METHOD PRIVATE NextScenario : EN_TestId

VAR_INPUT
	
	i_eTest	: EN_TestId;	// Scenario Just Checked
	
END_VAR


// --- Scenario Order ---

CASE i_eTest OF
	
	EN_TestId.SaFilterReject:
		
		NextScenario := EN_TestId.TimeoutHoldLast;
		
	EN_TestId.TimeoutHoldLast:
		
		NextScenario := EN_TestId.TimeoutUseDefault;
		
	EN_TestId.TimeoutUseDefault:
		
		NextScenario := EN_TestId.TimeoutSetInvalid;
		
	EN_TestId.TimeoutSetInvalid:
		
		NextScenario := EN_TestId.PermitSpeedHigh;
		
	EN_TestId.PermitSpeedHigh:
		
		NextScenario := EN_TestId.PermitParkBrake;
		
	EN_TestId.PermitParkBrake:
		
		NextScenario := EN_TestId.PermitDataLost;
		
	EN_TestId.PermitDataLost:
		
		NextScenario := EN_TestId.CfgInvalidRejected;
	
ELSE
	
	NextScenario := EN_TestId.None;
	
END_CASE
