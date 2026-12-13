(*==============================================================================
	Name		: PRG_ChassisData
	Brief		: Named Chassis Signals for the Superstructure
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Named Chassis Signals for the Superstructure

PROGRAM PRG_ChassisData


// --- Engine ---

GVL_Chassis.g_stData.stEngineSpeed	:= GVL_Spn.g_astSpn[EN_SpnIdx.EngineSpeed];
GVL_Chassis.g_stData.stActualTorque	:= GVL_Spn.g_astSpn[EN_SpnIdx.ActualTorque];
GVL_Chassis.g_stData.stDemandTorque	:= GVL_Spn.g_astSpn[EN_SpnIdx.DemandTorque];
GVL_Chassis.g_stData.stCoolantTemp	:= GVL_Spn.g_astSpn[EN_SpnIdx.CoolantTemp];
GVL_Chassis.g_stData.stOilTemp		:= GVL_Spn.g_astSpn[EN_SpnIdx.OilTemp];
GVL_Chassis.g_stData.stFuelPressure	:= GVL_Spn.g_astSpn[EN_SpnIdx.FuelPressure];
GVL_Chassis.g_stData.stOilPressure	:= GVL_Spn.g_astSpn[EN_SpnIdx.OilPressure];
GVL_Chassis.g_stData.stCoolantLevel	:= GVL_Spn.g_astSpn[EN_SpnIdx.CoolantLevel];



// --- Vehicle ---

GVL_Chassis.g_stData.stVehicleSpeed	:= GVL_Spn.g_astSpn[EN_SpnIdx.VehicleSpeed];
GVL_Chassis.g_stData.stPtoGovState	:= GVL_Spn.g_astSpn[EN_SpnIdx.PtoGovState];

GVL_Chassis.g_stData.eParkBrake := FN_SwitchState(
	i_stValue	:= GVL_Spn.g_astSpn[EN_SpnIdx.ParkBrake]);

GVL_Chassis.g_stData.eBrakeSwitch := FN_SwitchState(
	i_stValue	:= GVL_Spn.g_astSpn[EN_SpnIdx.BrakeSwitch]);

GVL_Chassis.g_stData.eClutchSwitch := FN_SwitchState(
	i_stValue	:= GVL_Spn.g_astSpn[EN_SpnIdx.ClutchSwitch]);

// PTO Active: Valid State Other Than 0 (Off / Disabled)
GVL_Chassis.g_stData.xPtoActive := GVL_Chassis.g_stData.stPtoGovState.xValid AND (GVL_Chassis.g_stData.stPtoGovState.rValue >= REAL#0.5);
