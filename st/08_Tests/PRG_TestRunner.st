(*==============================================================================
	Name		: PRG_TestRunner
	Brief		: Unit Tests on the Functions and Scenario Tests Through the Simulation
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Unit Tests on the Functions and Scenario Tests Through the Simulation

(*
	Start: GVL_Test.g_xRun or the HMI Test Button. Unit Tests Run In One Cycle.
	Each Scenario: Prepare (Faults Cleared, Test Configuration Applied, Wait for Valid Data),
	Inject (Fault or Value Set, Wait for the Reaction), Check. Scenarios Need the Simulation.
	The Run Uses the Default Configuration and Manual Simulation Values, and Restores the Active Configuration,
	the Edit Copy and the Simulation Values at the End.
*)

PROGRAM PRG_TestRunner

VAR
	
	// Sequence
	ePhase		: EN_TestPhase;	// Phase of the Run
	ePhaseLast	: EN_TestPhase;	// Phase of the Previous Cycle
	xNewPhase	: BOOL;			// Phase Changed In the Previous Cycle
	eTest		: EN_TestId;	// Scenario In Work
	eResult		: EN_TestId;	// Result Index
	tPhaseTime	: TIME;			// Wait Time of the Phase
	tonPhase	: TON;			// Phase Wait Timer
	
	// Saved State
	stSavedCfg			: ST_ChassisIfCfg;	// Active Configuration Before the Run
	xSavedProfileRun	: BOOL;				// Drive Profile Switch Before the Run
	rSavedSpeed			: REAL;				// Manual Vehicle Speed Before the Run
	rSavedRpm			: REAL;				// Manual Engine Speed Before the Run
	xSavedParkBrake		: BOOL;				// Manual Parking Brake Before the Run
	usiSavedPto			: USINT;			// Manual PTO State Before the Run
	stNoFault			: ST_SimFaultCmd;	// Every Fault Switch Off
	
	// Scenario Data
	stTestCfg		: ST_ChassisIfCfg;	// Configuration of the Scenario
	udiRejectBefore	: UDINT;			// EEC1 Source Rejects Before the Injection
	xPermitBefore	: BOOL;				// Permit Before the Injection
	
	// Unit Test Data
	fbDm1Test	: FB_Dm1Decoder;	// DM1 Decoder Under Test
	fbTpTest	: FB_TpBamRx;		// BAM Session Under Test
	stId		: ST_J1939Id;		// Parsed Identifier
	abData		: AR_CanData;		// Payload
	abZero		: AR_CanData;		// Payload With Every Byte 0
	xStarted	: BOOL;				// BAM Session Accepted
	xPass		: BOOL;				// Result of the Test In Work
	
END_VAR

VAR CONSTANT
	
	// DM1 Messages
	c_abDm1None	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE := [16#00, 16#FF, 4(16#00), 2(16#FF), 120(16#00)];					// Lamps Off, No DTC
	c_abDm1One	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE := [16#04, 16#FF, 16#6E, 16#00, 16#10, 16#01, 2(16#FF), 120(16#00)];	// Amber Lamp, SPN 110 FMI 16
	
	// TP.DT Packets of A DM1 With Three DTCs (14 Bytes)
	c_abTpDt1	: AR_CanData := [16#01, 16#14, 16#FF, 16#64, 16#00, 16#01, 16#02, 16#08];	// Sequence 1
	c_abTpDt2	: AR_CanData := [16#02, 16#F0, 16#E2, 16#01, 16#5E, 16#00, 16#12, 16#03];	// Sequence 2
	c_abTpDt3	: AR_CanData := [16#03, 7(16#FF)];											// Sequence 3 (Gap After Sequence 1)
	
END_VAR


// --- Start ---

IF (GVL_Test.g_xRun OR GVL_Hmi.g_stCmd.xRunTests) AND NOT GVL_Test.g_xBusy THEN
	
	GVL_Test.g_xRun		:= FALSE;
	GVL_Test.g_xBusy	:= TRUE;
	GVL_Test.g_uiPassed	:= UINT#0;
	GVL_Test.g_uiFailed	:= UINT#0;
	
	FOR eResult := EN_TestId.ParseIdPdu2 TO EN_TestId.CfgInvalidRejected DO
		
		GVL_Test.g_astResult[eResult].xDone	:= FALSE;
		GVL_Test.g_astResult[eResult].xPass	:= FALSE;
		
	END_FOR
	
	ePhase := EN_TestPhase.Unit;
	
END_IF



// --- Phase Timer ---

// Restarts In the Cycle After Each Phase Change
tonPhase(
	IN	:= ((ePhase = EN_TestPhase.Prepare) OR (ePhase = EN_TestPhase.Inject)) AND NOT xNewPhase,
	PT	:= tPhaseTime);



// --- Sequence ---

CASE ePhase OF
	
	EN_TestPhase.Idle,
	EN_TestPhase.Done:
		
		GVL_Test.g_eCurrent := EN_TestId.None;
		
	EN_TestPhase.Unit:
		
		RunUnitTests();
		
		IF GVL_Sim.g_xSimEnable THEN
			
			// Save What the Scenarios Change
			stSavedCfg			:= PVL_ChassisIfCfg.g_stActive;
			xSavedProfileRun	:= GVL_Sim.g_xProfileRun;
			rSavedSpeed			:= GVL_Sim.g_rSpeedManual;
			rSavedRpm			:= GVL_Sim.g_rRpmManual;
			xSavedParkBrake		:= GVL_Sim.g_xParkBrakeManual;
			usiSavedPto			:= GVL_Sim.g_usiPtoManual;
			
			eTest := EN_TestId.SaFilterReject;
			
			Prepare(
				i_eTest	:= eTest);
			
			ePhase := EN_TestPhase.Prepare;
			
		ELSE
			
			// No Simulation: Only the Unit Tests Run
			GVL_Test.g_xBusy	:= FALSE;
			ePhase				:= EN_TestPhase.Done;
			
		END_IF
		
	EN_TestPhase.Prepare:
		
		IF tonPhase.Q THEN
			
			Inject(
				i_eTest	:= eTest);
			
			ePhase := EN_TestPhase.Inject;
			
		END_IF
		
	EN_TestPhase.Inject:
		
		IF tonPhase.Q THEN
			
			ePhase := EN_TestPhase.Check;
			
		END_IF
		
	EN_TestPhase.Check:
		
		Report(
			i_eTest	:= eTest,
			i_xPass	:= CheckScenario(
				i_eTest	:= eTest));
		
		eTest := NextScenario(
			i_eTest	:= eTest);
		
		IF eTest = EN_TestId.None THEN
			
			ePhase := EN_TestPhase.Finish;
			
		ELSE
			
			Prepare(
				i_eTest	:= eTest);
			
			ePhase := EN_TestPhase.Prepare;
			
		END_IF
		
	EN_TestPhase.Finish:
		
		// Restore the Configuration and the Simulation
		GVL_Sim.g_stSimFault		:= stNoFault;
		GVL_Sim.g_xProfileRun		:= xSavedProfileRun;
		GVL_Sim.g_rSpeedManual		:= rSavedSpeed;
		GVL_Sim.g_rRpmManual		:= rSavedRpm;
		GVL_Sim.g_xParkBrakeManual	:= xSavedParkBrake;
		GVL_Sim.g_usiPtoManual		:= usiSavedPto;
		GVL_Cfg.g_stEdit			:= stSavedCfg;
		GVL_Hmi.g_stCmd.xApplyCfg	:= TRUE;
		GVL_Test.g_xBusy			:= FALSE;
		ePhase						:= EN_TestPhase.Done;
	
ELSE
	
	ePhase := EN_TestPhase.Finish;
	
END_CASE

GVL_Test.g_eCurrent	:= eTest;
xNewPhase			:= ePhase <> ePhaseLast;
ePhaseLast			:= ePhase;
