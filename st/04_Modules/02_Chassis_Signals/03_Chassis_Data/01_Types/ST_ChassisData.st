(*==============================================================================
	Name		: ST_ChassisData
	Brief		: Named Chassis Signals for the Superstructure
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Named Chassis Signals for the Superstructure

TYPE ST_ChassisData :
STRUCT
	
	// Engine
	stEngineSpeed	: ST_SpnValue;	// Engine Speed (rpm)
	stActualTorque	: ST_SpnValue;	// Actual Engine Torque (%)
	stDemandTorque	: ST_SpnValue;	// Driver's Demand Torque (%)
	stCoolantTemp	: ST_SpnValue;	// Engine Coolant Temperature (degC)
	stOilTemp		: ST_SpnValue;	// Engine Oil Temperature (degC)
	stFuelPressure	: ST_SpnValue;	// Fuel Delivery Pressure (kPa)
	stOilPressure	: ST_SpnValue;	// Engine Oil Pressure (kPa)
	stCoolantLevel	: ST_SpnValue;	// Engine Coolant Level (%)
	
	// Vehicle
	stVehicleSpeed	: ST_SpnValue;		// Wheel-Based Vehicle Speed (km/h)
	eParkBrake		: EN_SwitchState;	// Parking Brake
	eBrakeSwitch	: EN_SwitchState;	// Service Brake Switch
	eClutchSwitch	: EN_SwitchState;	// Clutch Switch
	stPtoGovState	: ST_SpnValue;		// PTO Governor State (0 = Off)
	xPtoActive		: BOOL;				// PTO Governor State Valid and Not Off
	
END_STRUCT
END_TYPE
