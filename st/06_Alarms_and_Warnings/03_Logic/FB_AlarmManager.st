(*==============================================================================
	Name		: FB_AlarmManager
	Brief		: Alarm List With Latching, Acknowledge and Class Summary
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Alarm List With Latching, Acknowledge and Class Summary

(*
	Set Is Called for Every Alarm Each Cycle Before the Body.
	A Latching Alarm Stays Until It Is Acknowledged and Its Cause Is Gone; A Non-Latching Alarm Follows Its Cause.
*)

FUNCTION_BLOCK FB_AlarmManager

VAR_INPUT
	
	i_xAck	: BOOL;	// Acknowledge All Alarms (One Scan)
	
END_VAR

VAR_OUTPUT
	
	o_axShown		: ARRAY[EN_AlarmId.BusOff..EN_AlarmId.RxBacklog] OF BOOL;	// Alarm Shown Per Identifier
	o_usiCount		: USINT;													// Shown Alarms
	o_xAnyUnacked	: BOOL;														// At Least One Alarm Not Acknowledged
	o_xAnyFault		: BOOL;														// At Least One Fault Class Alarm Shown
	
END_VAR

VAR
	
	l_astAlarm	: ARRAY[EN_AlarmId.BusOff..EN_AlarmId.RxBacklog] OF ST_Alarm;	// Alarm Table
	l_axCause	: ARRAY[EN_AlarmId.BusOff..EN_AlarmId.RxBacklog] OF BOOL;		// Cause Present In This Cycle
	l_eId		: EN_AlarmId;													// Alarm Index
	
END_VAR


// --- Acknowledge ---

IF i_xAck THEN
	
	FOR l_eId := EN_AlarmId.BusOff TO EN_AlarmId.RxBacklog DO
		
		l_astAlarm[l_eId].xUnacked := FALSE;
		
	END_FOR
	
END_IF



// --- Alarm List ---

o_usiCount		:= USINT#0;
o_xAnyUnacked	:= FALSE;
o_xAnyFault		:= FALSE;

FOR l_eId := EN_AlarmId.BusOff TO EN_AlarmId.RxBacklog DO
	
	IF GVL_AlarmDef.c_astAlarmDef[l_eId].xLatching THEN
		
		// Acknowledged and Cause Gone: the Alarm Leaves the List
		IF	l_astAlarm[l_eId].xShown		AND
			NOT l_astAlarm[l_eId].xUnacked	AND
			NOT l_axCause[l_eId]			THEN
			
			l_astAlarm[l_eId].xShown := FALSE;
			
		END_IF
		
	ELSE
		
		l_astAlarm[l_eId].xShown := l_axCause[l_eId];
		
		IF NOT l_astAlarm[l_eId].xShown THEN
			
			l_astAlarm[l_eId].xUnacked := FALSE;
			
		END_IF
		
	END_IF
	
	o_axShown[l_eId] := l_astAlarm[l_eId].xShown;
	
	IF l_astAlarm[l_eId].xShown THEN
		
		o_usiCount		:= o_usiCount + USINT#1;
		o_xAnyUnacked	:= o_xAnyUnacked OR l_astAlarm[l_eId].xUnacked;
		o_xAnyFault		:= o_xAnyFault OR (GVL_AlarmDef.c_astAlarmDef[l_eId].eClass = EN_AlarmClass.Fault);
		
	END_IF
	
END_FOR
