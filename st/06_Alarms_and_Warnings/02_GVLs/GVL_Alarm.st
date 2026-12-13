(*==============================================================================
	Name		: GVL_Alarm
	Brief		: Alarm List Status
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Alarm List Status

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Alarm Status (Written by PRG_Main)
	g_axShown		: ARRAY[EN_AlarmId.BusOff..EN_AlarmId.RxBacklog] OF BOOL;	// Alarm Shown Per Identifier
	g_usiCount		: USINT;													// Shown Alarms
	g_xAnyUnacked	: BOOL;														// At Least One Alarm Not Acknowledged
	g_xAnyFault		: BOOL;														// At Least One Fault Class Alarm Shown
	
END_VAR
