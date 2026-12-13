(*==============================================================================
	Name		: FB_SpnSignal
	Brief		: One Suspect Parameter: Extract, Classify, Scale, Range Check, Filter and Timeout Action
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// One Suspect Parameter: Extract, Classify, Scale, Range Check, Filter and Timeout Action

(*
	Order: Enable -> Parameter Group Timeout -> Frame Length -> J1939 State -> Scaling -> Range -> Filter.
	xValid Is FALSE In Every State Except Valid, Whatever the Timeout Action Is.
	Analog: tFilter Is A First-Order Time Constant. Discrete: A New State Must Stay for tFilter.
	The First Valid Value After Start or After A Fault Is Taken Without Filter.
*)

FUNCTION_BLOCK FB_SpnSignal

VAR_INPUT
	
	i_stCfg				: ST_SpnCfg;		// SPN Configuration
	i_xPgnEnable		: BOOL;				// Parameter Group Enabled
	i_eTimeoutAction	: EN_TimeoutAction;	// Value After A Parameter Group Timeout
	i_ePgnState			: EN_PgnState;		// Parameter Group Receive State
	i_xNewData			: BOOL;				// New Payload In This Cycle
	i_usiDlc			: USINT;			// Data Length Code of the Payload
	i_abData			: AR_CanData;		// Payload Bytes
	
END_VAR

VAR_OUTPUT
	
	o_stValue	: ST_SpnValue;	// Value, Raw Field and State
	
END_VAR

VAR
	
	l_udiRaw		: UDINT;		// Raw Bit Field
	l_eRawState		: EN_SpnState;	// State of the Raw Bit Field
	l_rNew			: REAL;			// Scaled Value of the New Frame
	l_rTarget		: REAL;			// Scaled Value of the Last Valid Frame
	l_xHasTarget	: BOOL;			// A Valid Scaled Value Is Present
	l_xFirst		: BOOL := TRUE;	// Next Valid Value Is Taken Without Filter
	l_xRestart		: BOOL;			// Discrete Value Changed In This Cycle
	l_tNow			: TIME;			// Time of This Call
	l_tLast			: TIME;			// Time of the Previous Call
	l_rDt			: REAL;			// Time Since the Previous Call (s)
	l_rTau			: REAL;			// Filter Time Constant (s)
	l_tonStable		: TON;			// Discrete Stable Time
	
END_VAR


// --- Cycle Time ---

l_tNow		:= TIME();
l_rDt		:= TIME_TO_REAL(l_tNow - l_tLast) / REAL#1000.0;
l_tLast		:= l_tNow;
l_xRestart	:= FALSE;



// --- Value State ---

IF NOT (i_stCfg.xEnable AND i_xPgnEnable) THEN
	
	o_stValue.eState	:= EN_SpnState.Disabled;
	o_stValue.rValue	:= REAL#0.0;
	l_xHasTarget		:= FALSE;
	l_xFirst			:= TRUE;
	
ELSIF i_ePgnState = EN_PgnState.Timeout THEN
	
	o_stValue.eState	:= EN_SpnState.Timeout;
	l_xHasTarget		:= FALSE;
	l_xFirst			:= TRUE;
	
	// Value Seen by the HMI and the Log; HoldLast Keeps the Last Value
	IF i_eTimeoutAction = EN_TimeoutAction.UseDefault THEN
		
		o_stValue.rValue := i_stCfg.rDefault;
		
	ELSIF i_eTimeoutAction = EN_TimeoutAction.SetInvalid THEN
		
		o_stValue.rValue := REAL#0.0;
		
	END_IF
	
ELSIF i_ePgnState <> EN_PgnState.Ok THEN
	
	// No Frame Received Yet
	o_stValue.eState	:= EN_SpnState.NoData;
	l_xHasTarget		:= FALSE;
	l_xFirst			:= TRUE;
	
ELSIF i_xNewData THEN
	
	// --- Decode the New Frame ---
	
	// Short Frame: the Field Is Not Fully Inside the Received Bytes
	IF USINT_TO_UINT(i_usiDlc) * UINT#8 < i_stCfg.uiStartBit + USINT_TO_UINT(i_stCfg.usiBitLen) THEN
		
		o_stValue.eState	:= EN_SpnState.Error;
		l_xHasTarget		:= FALSE;
		l_xFirst			:= TRUE;
		
	ELSE
		
		l_udiRaw := FN_SpnExtract(
			i_abData		:= i_abData,
			i_uiStartBit	:= i_stCfg.uiStartBit,
			i_usiBitLen		:= i_stCfg.usiBitLen);
		
		l_eRawState := FN_SpnClassify(
			i_udiRaw	:= l_udiRaw,
			i_usiBitLen	:= i_stCfg.usiBitLen);
		
		o_stValue.udiRaw	:= l_udiRaw;
		l_rNew				:= UDINT_TO_REAL(l_udiRaw) * i_stCfg.rScale + i_stCfg.rOffset;
		
		IF l_eRawState <> EN_SpnState.Valid THEN
			
			// Sender Reports Error or Not Available
			o_stValue.eState	:= l_eRawState;
			l_xHasTarget		:= FALSE;
			l_xFirst			:= TRUE;
			
		ELSIF (l_rNew < i_stCfg.rMin) OR (l_rNew > i_stCfg.rMax) THEN
			
			// Range Check, Value Clamped for the HMI
			o_stValue.eState	:= EN_SpnState.OutOfRange;
			o_stValue.rValue	:= LIMIT(i_stCfg.rMin, l_rNew, i_stCfg.rMax);
			l_xHasTarget		:= FALSE;
			l_xFirst			:= TRUE;
			
		ELSE
			
			// A Changed Discrete Value Restarts the Stable Time
			l_xRestart		:= l_xHasTarget AND (l_rNew <> l_rTarget);
			l_rTarget		:= l_rNew;
			l_xHasTarget	:= TRUE;
			
		END_IF
		
	END_IF
	
END_IF



// --- Filter ---

l_tonStable(
	IN	:= l_xHasTarget AND (i_stCfg.eKind = EN_SpnKind.Discrete) AND (l_rTarget <> o_stValue.rValue) AND NOT l_xRestart,
	PT	:= i_stCfg.tFilter);

IF l_xHasTarget THEN
	
	IF l_xFirst OR (i_stCfg.tFilter = T#0MS) THEN
		
		o_stValue.rValue	:= l_rTarget;
		l_xFirst			:= FALSE;
		
	ELSIF i_stCfg.eKind = EN_SpnKind.Discrete THEN
		
		// New State Accepted After the Stable Time
		IF l_tonStable.Q THEN
			
			o_stValue.rValue := l_rTarget;
			
		END_IF
		
	ELSE
		
		// First-Order Filter: Value Moves Towards the Target by DT / (Tau + DT)
		l_rTau				:= TIME_TO_REAL(i_stCfg.tFilter) / REAL#1000.0;
		o_stValue.rValue	:= o_stValue.rValue + (l_rTarget - o_stValue.rValue) * l_rDt / (l_rTau + l_rDt);
		
	END_IF
	
	o_stValue.eState := EN_SpnState.Valid;
	
END_IF

o_stValue.xValid := o_stValue.eState = EN_SpnState.Valid;
