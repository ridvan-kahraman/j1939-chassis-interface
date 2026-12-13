(*==============================================================================
	Name		: FB_Dm1Decoder
	Brief		: DM1 Lamps and Active DTC List of Every Reporting ECU
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// DM1 Lamps and Active DTC List of Every Reporting ECU

(*
	Load Is Called for Each DM1 Message of the Cycle, the Body Once Per Cycle After It.
	Each Source Keeps Its Own Lamps and DTCs; A Source Without DM1 for i_tSrcTimeout Is Removed.
	A Lamp Is On When One Source Reports It On.
*)

FUNCTION_BLOCK FB_Dm1Decoder

VAR_INPUT
	
	i_xEnable		: BOOL;			// DM1 Parameter Group Enabled
	i_tSrcTimeout	: TIME := T#3S;	// Source Removed When No DM1 Arrives Within This Time
	i_xLogEnable	: BOOL := TRUE;	// Report DTC Changes to the Event Log
	
END_VAR

VAR_OUTPUT
	
	o_stStatus	: ST_Dm1Status;										// Combined Lamps, DTC and Source Count
	o_astDtc	: ARRAY[1..GVL_J1939Const.c_usiDtcMax] OF ST_Dtc;	// Active DTC List, Used Entries First
	
END_VAR

VAR
	
	l_astSrc		: ARRAY[1..GVL_J1939Const.c_usiDm1SrcMax] OF ST_Dm1Src;	// Reporting Sources
	l_axSeen		: ARRAY[1..GVL_J1939Const.c_usiDtcMax] OF BOOL;			// DTC Found In the Message Being Loaded
	l_stDtcEmpty	: ST_Dtc;												// Empty DTC Entry
	l_stSrcEmpty	: ST_Dm1Src;											// Empty Source Entry
	l_usiSrc		: USINT;												// Source Position
	l_usiDtc		: USINT;												// DTC Position
	l_usiNext		: USINT;												// Next Position for the Compacted List
	l_tNow			: TIME;													// Time of This Call
	l_xOverflow		: BOOL;													// Entries Lost Since the List Was Last Empty
	
END_VAR


// --- Disabled or Silent Sources ---

l_tNow := TIME();

FOR l_usiSrc := USINT#1 TO GVL_J1939Const.c_usiDm1SrcMax DO
	
	IF l_astSrc[l_usiSrc].xUsed THEN
		
		IF	NOT i_xEnable											OR
			(l_tNow - l_astSrc[l_usiSrc].tLastRx > i_tSrcTimeout)	THEN
			
			RemoveSource(
				i_usiSrc	:= l_usiSrc);
			
		END_IF
		
	END_IF
	
END_FOR



// --- Compact the DTC List ---

l_usiNext := USINT#1;

FOR l_usiDtc := USINT#1 TO GVL_J1939Const.c_usiDtcMax DO
	
	IF o_astDtc[l_usiDtc].xUsed THEN
		
		IF l_usiDtc <> l_usiNext THEN
			
			o_astDtc[l_usiNext]	:= o_astDtc[l_usiDtc];
			o_astDtc[l_usiDtc]	:= l_stDtcEmpty;
			
		END_IF
		
		l_usiNext := l_usiNext + USINT#1;
		
	END_IF
	
END_FOR



// --- Status ---

o_stStatus.eMil := CombineLamp(
	i_usiShift	:= USINT#6);

o_stStatus.eRedStop := CombineLamp(
	i_usiShift	:= USINT#4);

o_stStatus.eAmber := CombineLamp(
	i_usiShift	:= USINT#2);

o_stStatus.eProtect := CombineLamp(
	i_usiShift	:= USINT#0);

o_stStatus.usiDtcCount	:= l_usiNext - USINT#1;
o_stStatus.usiSrcCount	:= USINT#0;

FOR l_usiSrc := USINT#1 TO GVL_J1939Const.c_usiDm1SrcMax DO
	
	IF l_astSrc[l_usiSrc].xUsed THEN
		
		o_stStatus.usiSrcCount := o_stStatus.usiSrcCount + USINT#1;
		
	END_IF
	
END_FOR

IF o_stStatus.usiDtcCount = USINT#0 THEN
	
	l_xOverflow := FALSE;
	
END_IF

o_stStatus.xOverflow := l_xOverflow;
