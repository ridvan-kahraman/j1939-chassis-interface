(*==============================================================================
	Name		: FB_SuperstructurePermit
	Brief		: Work Permit From Chassis Data With the First Blocking Reason
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Work Permit From Chassis Data With the First Blocking Reason

(*
	Missing or Bad Data Always Blocks. Speed and Engine Speed Use A Hysteresis, So the Permit Does Not Chatter.
	This Is An Operational Interlock, Not A Safety Function.
*)

FUNCTION_BLOCK FB_SuperstructurePermit

VAR_INPUT
	
	i_stCfg		: ST_InterlockCfg;	// Permit Conditions
	i_stData	: ST_ChassisData;	// Chassis Signals
	
END_VAR

VAR_OUTPUT
	
	o_xPermit	: BOOL;											// Superstructure May Work
	o_eBlock	: EN_PermitBlock := EN_PermitBlock.InvalidCfg;	// First Reason That Blocks the Permit
	
END_VAR

VAR
	
	l_xCfgValid		: BOOL;	// Permit Conditions Valid
	l_xSpeedOk		: BOOL;	// Vehicle Speed Below the Limit (With Hysteresis)
	l_xRpmAboveMin	: BOOL;	// Engine Speed Above the Window Start (With Hysteresis)
	l_xRpmBelowMax	: BOOL;	// Engine Speed Below the Window End (With Hysteresis)
	
END_VAR


// --- Configuration Check ---

l_xCfgValid := FN_ValInterlockCfg(
	i_stCfg	:= i_stCfg);



// --- Hysteresis ---

IF NOT i_stData.stVehicleSpeed.xValid THEN
	
	l_xSpeedOk := FALSE;
	
ELSIF i_stData.stVehicleSpeed.rValue > i_stCfg.rSpeedMaxKph THEN
	
	l_xSpeedOk := FALSE;
	
ELSIF i_stData.stVehicleSpeed.rValue < i_stCfg.rSpeedMaxKph - i_stCfg.rSpeedHystKph THEN
	
	l_xSpeedOk := TRUE;
	
END_IF

IF NOT i_stData.stEngineSpeed.xValid THEN
	
	l_xRpmAboveMin	:= FALSE;
	l_xRpmBelowMax	:= FALSE;
	
ELSE
	
	IF i_stData.stEngineSpeed.rValue < i_stCfg.rRpmMin THEN
		
		l_xRpmAboveMin := FALSE;
		
	ELSIF i_stData.stEngineSpeed.rValue > i_stCfg.rRpmMin + i_stCfg.rRpmHyst THEN
		
		l_xRpmAboveMin := TRUE;
		
	END_IF
	
	IF i_stData.stEngineSpeed.rValue > i_stCfg.rRpmMax THEN
		
		l_xRpmBelowMax := FALSE;
		
	ELSIF i_stData.stEngineSpeed.rValue < i_stCfg.rRpmMax - i_stCfg.rRpmHyst THEN
		
		l_xRpmBelowMax := TRUE;
		
	END_IF
	
END_IF



// --- First Blocking Reason ---

IF NOT l_xCfgValid THEN
	
	o_eBlock := EN_PermitBlock.InvalidCfg;
	
ELSIF i_stCfg.xSpeedCheckEn AND NOT i_stData.stVehicleSpeed.xValid THEN
	
	o_eBlock := EN_PermitBlock.SpeedNotValid;
	
ELSIF i_stCfg.xSpeedCheckEn AND NOT l_xSpeedOk THEN
	
	o_eBlock := EN_PermitBlock.SpeedHigh;
	
ELSIF i_stCfg.xRpmCheckEn AND NOT i_stData.stEngineSpeed.xValid THEN
	
	o_eBlock := EN_PermitBlock.RpmNotValid;
	
ELSIF i_stCfg.xRpmCheckEn AND NOT l_xRpmAboveMin THEN
	
	o_eBlock := EN_PermitBlock.RpmLow;
	
ELSIF i_stCfg.xRpmCheckEn AND NOT l_xRpmBelowMax THEN
	
	o_eBlock := EN_PermitBlock.RpmHigh;
	
ELSIF	i_stCfg.xParkBrakeReq						AND
		(i_stData.eParkBrake <> EN_SwitchState.On)	AND
		(i_stData.eParkBrake <> EN_SwitchState.Off)	THEN
	
	o_eBlock := EN_PermitBlock.ParkBrakeNotValid;
	
ELSIF i_stCfg.xParkBrakeReq AND (i_stData.eParkBrake <> EN_SwitchState.On) THEN
	
	o_eBlock := EN_PermitBlock.ParkBrakeNotSet;
	
ELSIF i_stCfg.xPtoReq AND NOT i_stData.stPtoGovState.xValid THEN
	
	o_eBlock := EN_PermitBlock.PtoNotValid;
	
ELSIF i_stCfg.xPtoReq AND NOT i_stData.xPtoActive THEN
	
	o_eBlock := EN_PermitBlock.PtoNotActive;
	
ELSE
	
	o_eBlock := EN_PermitBlock.None;
	
END_IF

o_xPermit := o_eBlock = EN_PermitBlock.None;
