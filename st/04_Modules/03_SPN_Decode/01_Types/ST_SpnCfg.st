(*==============================================================================
	Name		: ST_SpnCfg
	Brief		: Configuration of One Suspect Parameter
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Configuration of One Suspect Parameter

TYPE ST_SpnCfg :
STRUCT
	
	xEnable		: BOOL;			// Decode This SPN
	ePgn		: EN_PgnIdx;	// Parameter Group That Carries the SPN
	uiStartBit	: UINT;			// Start Bit 0 to 63 (Byte 1 Bit 1 = 0)
	usiBitLen	: USINT;		// Bit Length: 2 to 7, 8, 16, 24 or 32
	eKind		: EN_SpnKind;	// Analog or Discrete
	rScale		: REAL;			// Resolution Per Bit
	rOffset		: REAL;			// Offset Added After Scaling
	rMin		: REAL;			// Lowest Valid Scaled Value
	rMax		: REAL;			// Highest Valid Scaled Value
	tFilter		: TIME;			// Filter Time Constant (Analog) or Stable Time (Discrete)
	rDefault	: REAL;			// Value for the UseDefault Timeout Action
	
END_STRUCT
END_TYPE
