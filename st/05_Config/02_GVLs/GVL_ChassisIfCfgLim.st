(*==============================================================================
	Name		: GVL_ChassisIfCfgLim
	Brief		: Validation Limits of the Chassis Interface Configuration
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Validation Limits of the Chassis Interface Configuration

{attribute 'qualified_only'}

VAR_GLOBAL CONSTANT
	
	// Validation Limits
	c_stLim	: ST_ChassisIfCfgLim := (	// Validation Limits
		udiPgnMax := 16#3FFFF,
		usiOwnAddrMax := 253,
		tTimeoutMin := T#20MS,
		tTimeoutMax := T#10S,
		uiFrameBits := 64,
		usiBitLenMax := 32,
		tFilterMax := T#10S,
		rSpeedMaxLim := 30.0,
		rRpmMaxLim := 4000.0
	);
	
END_VAR
