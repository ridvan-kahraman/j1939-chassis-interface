(*==============================================================================
	Name		: ST_TestResult
	Brief		: Result of One Test Case
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Result of One Test Case

TYPE ST_TestResult :
STRUCT
	
	xDone	: BOOL;	// Test Ran In the Last Run
	xPass	: BOOL;	// Test Passed
	
END_STRUCT
END_TYPE
