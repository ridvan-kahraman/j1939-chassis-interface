(*==============================================================================
	Name		: GVL_ChassisIfCfgDflt
	Brief		: Default Configuration of the Chassis Interface
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Default Configuration of the Chassis Interface

(*
	Positions and Scales Are the Published J1939 Values.
	Check Them Against the Chassis Documentation Before Use.
*)

{attribute 'qualified_only'}

VAR_GLOBAL CONSTANT
	
	// Default Configuration
	c_stCfg	: ST_ChassisIfCfg := (	// Default Configuration
		eBitrate := EN_CanBitrate.Kbit250,
		usiOwnAddr := 128,
		astPgn := [
			(xEnable := TRUE, udiPgn := 61444, xSaFilterEn := TRUE, usiSa := 0, tTimeout := T#100MS, eTimeoutAction := EN_TimeoutAction.HoldLast),
			(xEnable := TRUE, udiPgn := 65265, xSaFilterEn := FALSE, usiSa := 0, tTimeout := T#300MS, eTimeoutAction := EN_TimeoutAction.HoldLast),
			(xEnable := TRUE, udiPgn := 65262, xSaFilterEn := TRUE, usiSa := 0, tTimeout := T#3S, eTimeoutAction := EN_TimeoutAction.HoldLast),
			(xEnable := TRUE, udiPgn := 65263, xSaFilterEn := TRUE, usiSa := 0, tTimeout := T#1500MS, eTimeoutAction := EN_TimeoutAction.HoldLast),
			(xEnable := TRUE, udiPgn := 65226, xSaFilterEn := FALSE, usiSa := 0, tTimeout := T#3S, eTimeoutAction := EN_TimeoutAction.HoldLast)
		],
		astSpn := [
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eec1, uiStartBit := 24, usiBitLen := 16, eKind := EN_SpnKind.Analog, rScale := 0.125, rOffset := 0.0, rMin := 0.0, rMax := 8031.875, tFilter := T#0MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eec1, uiStartBit := 16, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 1.0, rOffset := -125.0, rMin := -125.0, rMax := 125.0, tFilter := T#0MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eec1, uiStartBit := 8, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 1.0, rOffset := -125.0, rMin := -125.0, rMax := 125.0, tFilter := T#0MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Ccvs1, uiStartBit := 8, usiBitLen := 16, eKind := EN_SpnKind.Analog, rScale := 0.00390625, rOffset := 0.0, rMin := 0.0, rMax := 250.99609375, tFilter := T#0MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Ccvs1, uiStartBit := 2, usiBitLen := 2, eKind := EN_SpnKind.Discrete, rScale := 1.0, rOffset := 0.0, rMin := 0.0, rMax := 1.0, tFilter := T#200MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Ccvs1, uiStartBit := 28, usiBitLen := 2, eKind := EN_SpnKind.Discrete, rScale := 1.0, rOffset := 0.0, rMin := 0.0, rMax := 1.0, tFilter := T#100MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Ccvs1, uiStartBit := 30, usiBitLen := 2, eKind := EN_SpnKind.Discrete, rScale := 1.0, rOffset := 0.0, rMin := 0.0, rMax := 1.0, tFilter := T#100MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Ccvs1, uiStartBit := 48, usiBitLen := 5, eKind := EN_SpnKind.Discrete, rScale := 1.0, rOffset := 0.0, rMin := 0.0, rMax := 29.0, tFilter := T#200MS, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Et1, uiStartBit := 0, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 1.0, rOffset := -40.0, rMin := -40.0, rMax := 210.0, tFilter := T#2S, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Et1, uiStartBit := 16, usiBitLen := 16, eKind := EN_SpnKind.Analog, rScale := 0.03125, rOffset := -273.0, rMin := -273.0, rMax := 1734.96875, tFilter := T#2S, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eflp1, uiStartBit := 0, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 4.0, rOffset := 0.0, rMin := 0.0, rMax := 1000.0, tFilter := T#1S, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eflp1, uiStartBit := 24, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 4.0, rOffset := 0.0, rMin := 0.0, rMax := 1000.0, tFilter := T#1S, rDefault := 0.0),
			(xEnable := TRUE, ePgn := EN_PgnIdx.Eflp1, uiStartBit := 56, usiBitLen := 8, eKind := EN_SpnKind.Analog, rScale := 0.4, rOffset := 0.0, rMin := 0.0, rMax := 100.0, tFilter := T#2S, rDefault := 0.0)
		],
		stInterlock := (xSpeedCheckEn := TRUE, rSpeedMaxKph := 3.0, rSpeedHystKph := 1.0, xRpmCheckEn := TRUE, rRpmMin := 600.0, rRpmMax := 2200.0, rRpmHyst := 50.0, xParkBrakeReq := TRUE, xPtoReq := FALSE),
		stLog := (uiBufSize := 64, axLogPgn := [TRUE, TRUE, TRUE, TRUE, TRUE], xDm1History := TRUE, xPermitHistory := TRUE)
	);
	
END_VAR
