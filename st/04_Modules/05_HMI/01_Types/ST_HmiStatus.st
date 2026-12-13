(*==============================================================================
	Name		: ST_HmiStatus
	Brief		: Status Shown on the HMI Pages
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Status Shown on the HMI Pages

TYPE ST_HmiStatus :
STRUCT
	
	// Chassis Signals and Permit
	stChassis	: ST_ChassisData;										// Named Chassis Signals
	aePgnState	: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF EN_PgnState;	// Receive State Per Parameter Group
	xBusOk		: BOOL;													// CAN Port Open and Not Bus Off
	xPermit		: BOOL;													// Superstructure Work Permit Given
	eBlock		: EN_PermitBlock;										// First Reason That Blocks the Permit
	sBlock		: STRING(40);											// Block Reason As Text
	
	// Values of the Live Page
	rEngineSpeed	: REAL;	// Engine Speed (rpm)
	rVehicleSpeed	: REAL;	// Vehicle Speed (km/h)
	rCoolantTemp	: REAL;	// Coolant Temperature (degC)
	rOilTemp		: REAL;	// Oil Temperature (degC)
	rOilPressure	: REAL;	// Oil Pressure (kPa)
	rFuelPressure	: REAL;	// Fuel Pressure (kPa)
	rCoolantLevel	: REAL;	// Coolant Level (%)
	
	// Diagnostics
	stDm1			: ST_Dm1Status;												// Combined DM1 Lamps and DTC Count
	astDtc			: ARRAY[1..GVL_J1939Const.c_usiDtcMax] OF ST_Dtc;			// Active DTC List
	astLog			: ARRAY[1..GVL_J1939Const.c_usiLogViewSize] OF ST_LogEntry;	// Newest Log Entries, Newest First
	asLogText		: ARRAY[1..GVL_J1939Const.c_usiLogViewSize] OF STRING(60);	// Text of the Newest Log Entries
	uiLogCount		: UINT;														// Entries In the Event Log
	usiAlarmCount	: USINT;													// Shown Alarms
	xAnyUnacked		: BOOL;														// At Least One Alarm Not Acknowledged
	
	// Configuration, Simulation and Tests
	xCfgValid		: BOOL;	// Active Configuration Valid
	xApplyRejected	: BOOL;	// Last Apply Rejected (Edit Copy Invalid)
	xSimEnable		: BOOL;	// Simulation Active
	uiTestPassed	: UINT;	// Passed Tests In the Last Run
	uiTestFailed	: UINT;	// Failed Tests In the Last Run
	
END_STRUCT
END_TYPE
