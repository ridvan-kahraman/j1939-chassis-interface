(*==============================================================================
	Name		: EN_TestPhase
	Brief		: Phases of A Test Run
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Phases of A Test Run

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TestPhase :
(
	
	Idle	:=	0,	// No Run Since Start
	Unit	:=	1,	// Unit Tests on the Functions and Function Blocks
	Prepare	:=	2,	// Scenario: Clear Faults, Apply the Test Configuration, Wait for Valid Data
	Inject	:=	3,	// Scenario: Set the Fault or Value, Wait for the Reaction
	Check	:=	4,	// Scenario: Check the Outputs
	Finish	:=	5,	// Restore Configuration and Simulation
	Done	:=	6	// Run Finished
	
)USINT;
END_TYPE
