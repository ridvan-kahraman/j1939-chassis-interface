(*==============================================================================
	Name		: PRG_HmiChassisLive
	Brief		: Display Values for Visu_ChassisLive
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Display Values for Visu_ChassisLive

PROGRAM PRG_HmiChassisLive

VAR
	
	// Display Values
	rAlarmCount		: REAL;	// Display Copy of GVL_Hmi.g_stStatus.usiAlarmCount
	
	// Bar Positions
	iPxEngineSpeed	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rEngineSpeed (Pixels)
	iPxVehicleSpeed	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rVehicleSpeed (Pixels)
	iPxCoolantTemp	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rCoolantTemp (Pixels)
	iPxOilTemp		: INT;	// Bar Position of GVL_Hmi.g_stStatus.rOilTemp (Pixels)
	iPxOilPressure	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rOilPressure (Pixels)
	iPxFuelPressure	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rFuelPressure (Pixels)
	iPxCoolantLevel	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rCoolantLevel (Pixels)
	
	// State Panels
	iStatePanel1	: INT;	// Shown State of the EEC1 Card (0 Idle, Then One Per State In Order)
	iStatePanel2	: INT;	// Shown State of the CCVS1 Card (0 Idle, Then One Per State In Order)
	iStatePanel3	: INT;	// Shown State of the ET1 Card (0 Idle, Then One Per State In Order)
	iStatePanel4	: INT;	// Shown State of the EFLP1 Card (0 Idle, Then One Per State In Order)
	iStatePanel5	: INT;	// Shown State of the DM1 Card (0 Idle, Then One Per State In Order)
	iStatePanel6	: INT;	// Shown State of the CAN Bus Card (0 Idle, Then One Per State In Order)
	
END_VAR

VAR CONSTANT
	
	// Constants
	c_rEngineSpeedMin	: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rEngineSpeed
	c_rEngineSpeedSpan	: REAL := REAL#3000.0;	// Scale Span of GVL_Hmi.g_stStatus.rEngineSpeed
	c_rBarLenPx			: REAL := REAL#249.0;	// Bar Length (Pixels)
	c_rVehicleSpeedMin	: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rVehicleSpeed
	c_rVehicleSpeedSpan	: REAL := REAL#100.0;	// Scale Span of GVL_Hmi.g_stStatus.rVehicleSpeed
	c_rCoolantTempMin	: REAL := REAL#-40.0;	// Scale Minimum of GVL_Hmi.g_stStatus.rCoolantTemp
	c_rCoolantTempSpan	: REAL := REAL#250.0;	// Scale Span of GVL_Hmi.g_stStatus.rCoolantTemp
	c_rOilTempMin		: REAL := REAL#-40.0;	// Scale Minimum of GVL_Hmi.g_stStatus.rOilTemp
	c_rOilTempSpan		: REAL := REAL#250.0;	// Scale Span of GVL_Hmi.g_stStatus.rOilTemp
	c_rOilPressureMin	: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rOilPressure
	c_rOilPressureSpan	: REAL := REAL#1000.0;	// Scale Span of GVL_Hmi.g_stStatus.rOilPressure
	c_rFuelPressureMin	: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rFuelPressure
	c_rFuelPressureSpan	: REAL := REAL#1000.0;	// Scale Span of GVL_Hmi.g_stStatus.rFuelPressure
	c_rCoolantLevelMin	: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rCoolantLevel
	c_rCoolantLevelSpan	: REAL := REAL#100.0;	// Scale Span of GVL_Hmi.g_stStatus.rCoolantLevel
	
END_VAR


// --- Display Values ---

rAlarmCount := ANY_TO_REAL(GVL_Hmi.g_stStatus.usiAlarmCount);



// --- Bar Positions ---

iPxEngineSpeed	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rEngineSpeed - c_rEngineSpeedMin) / c_rEngineSpeedSpan, REAL#1.0) * c_rBarLenPx);
iPxVehicleSpeed	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rVehicleSpeed - c_rVehicleSpeedMin) / c_rVehicleSpeedSpan, REAL#1.0) * c_rBarLenPx);
iPxCoolantTemp	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rCoolantTemp - c_rCoolantTempMin) / c_rCoolantTempSpan, REAL#1.0) * c_rBarLenPx);
iPxOilTemp		:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rOilTemp - c_rOilTempMin) / c_rOilTempSpan, REAL#1.0) * c_rBarLenPx);
iPxOilPressure	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rOilPressure - c_rOilPressureMin) / c_rOilPressureSpan, REAL#1.0) * c_rBarLenPx);
iPxFuelPressure	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rFuelPressure - c_rFuelPressureMin) / c_rFuelPressureSpan, REAL#1.0) * c_rBarLenPx);
iPxCoolantLevel	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rCoolantLevel - c_rCoolantLevelMin) / c_rCoolantLevelSpan, REAL#1.0) * c_rBarLenPx);



// --- State Panels ---

IF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eec1] = EN_PgnState.Timeout THEN
	
	iStatePanel1 := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eec1] = EN_PgnState.WaitFirst THEN
	
	iStatePanel1 := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eec1] = EN_PgnState.Ok THEN
	
	iStatePanel1 := INT#3;
	
ELSE
	
	iStatePanel1 := INT#0;
	
END_IF

IF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Ccvs1] = EN_PgnState.Timeout THEN
	
	iStatePanel2 := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Ccvs1] = EN_PgnState.WaitFirst THEN
	
	iStatePanel2 := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Ccvs1] = EN_PgnState.Ok THEN
	
	iStatePanel2 := INT#3;
	
ELSE
	
	iStatePanel2 := INT#0;
	
END_IF

IF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Et1] = EN_PgnState.Timeout THEN
	
	iStatePanel3 := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Et1] = EN_PgnState.WaitFirst THEN
	
	iStatePanel3 := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Et1] = EN_PgnState.Ok THEN
	
	iStatePanel3 := INT#3;
	
ELSE
	
	iStatePanel3 := INT#0;
	
END_IF

IF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eflp1] = EN_PgnState.Timeout THEN
	
	iStatePanel4 := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eflp1] = EN_PgnState.WaitFirst THEN
	
	iStatePanel4 := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Eflp1] = EN_PgnState.Ok THEN
	
	iStatePanel4 := INT#3;
	
ELSE
	
	iStatePanel4 := INT#0;
	
END_IF

IF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Dm1] = EN_PgnState.Timeout THEN
	
	iStatePanel5 := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Dm1] = EN_PgnState.WaitFirst THEN
	
	iStatePanel5 := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.aePgnState[EN_PgnIdx.Dm1] = EN_PgnState.Ok THEN
	
	iStatePanel5 := INT#3;
	
ELSE
	
	iStatePanel5 := INT#0;
	
END_IF

IF GVL_Hmi.g_stStatus.xBusOk THEN
	
	iStatePanel6 := INT#1;
	
ELSE
	
	iStatePanel6 := INT#0;
	
END_IF
