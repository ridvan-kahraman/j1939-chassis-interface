(*==============================================================================
	Name		: GVL_AlarmDef
	Brief		: Class and Latching of Every Alarm
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Class and Latching of Every Alarm

{attribute 'qualified_only'}

VAR_GLOBAL CONSTANT
	
	// Alarm Definitions In EN_AlarmId Order
	c_astAlarmDef	: ARRAY[EN_AlarmId.BusOff..EN_AlarmId.RxBacklog] OF ST_AlarmDef := [	// Alarm Definitions
		(eClass := EN_AlarmClass.Fault, xLatching := TRUE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE),
		(eClass := EN_AlarmClass.Fault, xLatching := TRUE),
		(eClass := EN_AlarmClass.Fault, xLatching := TRUE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE),
		(eClass := EN_AlarmClass.Fault, xLatching := FALSE),
		(eClass := EN_AlarmClass.Warning, xLatching := FALSE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE),
		(eClass := EN_AlarmClass.Warning, xLatching := TRUE)
	];
	
END_VAR
