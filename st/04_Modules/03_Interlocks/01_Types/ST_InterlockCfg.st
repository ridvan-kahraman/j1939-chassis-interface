(*==============================================================================
	Name		: ST_InterlockCfg
	Brief		: Configuration of the Superstructure Work Permit
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Configuration of the Superstructure Work Permit

TYPE ST_InterlockCfg :
STRUCT
	
	xSpeedCheckEn	: BOOL;	// Vehicle Speed Must Stay Below the Limit
	rSpeedMaxKph	: REAL;	// Vehicle Speed Limit (km/h)
	rSpeedHystKph	: REAL;	// Speed Hysteresis Below the Limit (km/h)
	xRpmCheckEn		: BOOL;	// Engine Speed Must Stay In the Window
	rRpmMin			: REAL;	// Lowest Engine Speed (rpm)
	rRpmMax			: REAL;	// Highest Engine Speed (rpm)
	rRpmHyst		: REAL;	// Engine Speed Hysteresis Inside the Window (rpm)
	xParkBrakeReq	: BOOL;	// Parking Brake Must Be Set
	xPtoReq			: BOOL;	// PTO Governor Must Be Active
	
END_STRUCT
END_TYPE
