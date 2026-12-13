(*==============================================================================
	Name		: BuildEec1
	Brief		: Fill the EEC1 Payload From An Engine Speed
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Fill the EEC1 Payload From An Engine Speed

METHOD PRIVATE BuildEec1

VAR_INPUT
	
	i_rRpm		: REAL;	// Engine Speed (rpm)
	i_xRpmError	: BOOL;	// Send the Engine Speed In the Error Range
	
END_VAR

VAR
	
	l_uiRaw		: UINT;	// Raw Engine Speed, 0.125 (rpm) Per Bit
	l_rTorque	: REAL;	// Actual Torque (%)
	
END_VAR


// --- Payload ---

// Error Indicator Range of A 16-Bit Field: 16#FE00 to 16#FEFF
IF i_xRpmError THEN
	
	l_uiRaw := UINT#16#FE00;
	
ELSE
	
	l_uiRaw := REAL_TO_UINT(i_rRpm / REAL#0.125);
	
END_IF

l_rTorque := LIMIT(REAL#0.0, REAL#10.0 + (i_rRpm - REAL#700.0) / REAL#20.0, REAL#100.0);

// Byte 1: Torque Mode Not Available; Bytes 2-3: Demand and Actual Torque + 125; Bytes 4-5: Engine Speed
abData[EN_CanByte.Byte1]	:= BYTE#16#F0;
abData[EN_CanByte.Byte2]	:= REAL_TO_BYTE(l_rTorque + REAL#125.0);
abData[EN_CanByte.Byte3]	:= REAL_TO_BYTE(l_rTorque + REAL#125.0);
abData[EN_CanByte.Byte4]	:= UINT_TO_BYTE(l_uiRaw);
abData[EN_CanByte.Byte5]	:= WORD_TO_BYTE(SHR(UINT_TO_WORD(l_uiRaw), 8));
abData[EN_CanByte.Byte6]	:= BYTE#16#FF;
abData[EN_CanByte.Byte7]	:= BYTE#16#FF;
abData[EN_CanByte.Byte8]	:= BYTE#16#FF;
