(*==============================================================================
	Name		: GVL_Test
	Brief		: Test Run Results
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Test Run Results

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Start
	g_xRun	: BOOL;	// Start A Test Run (Cleared When the Run Starts)
	
	// Results
	g_astResult	: ARRAY[EN_TestId.ParseIdPdu2..EN_TestId.CfgInvalidRejected] OF ST_TestResult;	// Result Per Test
	g_uiPassed	: UINT;																			// Passed Tests
	g_uiFailed	: UINT;																			// Failed Tests
	g_xBusy		: BOOL;																			// Test Run In Progress
	g_eCurrent	: EN_TestId;																	// Scenario Test In Progress
	
END_VAR
