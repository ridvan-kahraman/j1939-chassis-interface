(*==============================================================================
	Name		: Report
	Brief		: Store the Result of One Test and Count It
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Store the Result of One Test and Count It

METHOD PRIVATE Report

VAR_INPUT
	
	i_eTest	: EN_TestId;	// Test
	i_xPass	: BOOL;			// Test Passed
	
END_VAR


// --- Result ---

IF i_eTest <> EN_TestId.None THEN
	
	GVL_Test.g_astResult[i_eTest].xDone	:= TRUE;
	GVL_Test.g_astResult[i_eTest].xPass	:= i_xPass;
	
	IF i_xPass THEN
		
		GVL_Test.g_uiPassed := GVL_Test.g_uiPassed + UINT#1;
		
	ELSE
		
		GVL_Test.g_uiFailed := GVL_Test.g_uiFailed + UINT#1;
		
	END_IF
	
END_IF
