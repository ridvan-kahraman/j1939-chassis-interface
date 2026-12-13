(*==============================================================================
	Name		: EN_SpnIdx
	Brief		: Index of the Decoded Suspect Parameters
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Index of the Decoded Suspect Parameters

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_SpnIdx :
(
	
	EngineSpeed		:=	1,	// SPN 190 Engine Speed (EEC1)
	ActualTorque	:=	2,	// SPN 513 Actual Engine Percent Torque (EEC1)
	DemandTorque	:=	3,	// SPN 512 Driver's Demand Engine Percent Torque (EEC1)
	VehicleSpeed	:=	4,	// SPN 84 Wheel-Based Vehicle Speed (CCVS1)
	ParkBrake		:=	5,	// SPN 70 Parking Brake Switch (CCVS1)
	BrakeSwitch		:=	6,	// SPN 597 Brake Switch (CCVS1)
	ClutchSwitch	:=	7,	// SPN 598 Clutch Switch (CCVS1)
	PtoGovState		:=	8,	// SPN 976 PTO Governor State (CCVS1)
	CoolantTemp		:=	9,	// SPN 110 Engine Coolant Temperature (ET1)
	OilTemp			:=	10,	// SPN 175 Engine Oil Temperature 1 (ET1)
	FuelPressure	:=	11,	// SPN 94 Fuel Delivery Pressure (EFL/P1)
	OilPressure		:=	12,	// SPN 100 Engine Oil Pressure (EFL/P1)
	CoolantLevel	:=	13	// SPN 111 Engine Coolant Level (EFL/P1)
	
)USINT;
END_TYPE
