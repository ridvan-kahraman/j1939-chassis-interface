(*==============================================================================
	Name		: PRG_J1939Rx
	Brief		: Drain the CAN Port, Dispatch J1939 Frames and Supervise Every Parameter Group
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Drain the CAN Port, Dispatch J1939 Frames and Supervise Every Parameter Group

(*
	Every Frame Is Processed on Its Own; Nothing Is Overwritten Before It Was Looked At.
	The Layer Delivers Raw Payload Bytes and A State Per Parameter Group. It Does Not Scale Anything.
*)

PROGRAM PRG_J1939Rx

VAR
	
	// Configuration and Port
	refCfg			: REFERENCE TO ST_ChassisIfCfg;				// Active Configuration
	xOpened			: BOOL;										// Port Opened
	eBitrateOpen	: EN_CanBitrate := EN_CanBitrate.Kbit250;	// Bitrate the Port Was Opened With
	xBusOk			: BOOL;										// Port Open and Not Bus Off
	
	// Frame Handling
	stFrame		: ST_CanFrame;	// Frame In Work
	stId		: ST_J1939Id;	// Parsed Identifier of the Frame In Work
	xGotFrame	: BOOL;			// Frame Taken From the Port
	uiFrames	: UINT;			// Frames Read In This Cycle
	
	// Transport Protocol Sessions
	afbTp	: ARRAY[EN_TpSlot.Slot1..EN_TpSlot.Slot4] OF FB_TpBamRx;	// BAM Session Per Sender
	eSlot	: EN_TpSlot;												// Session Slot
	
	// Supervision
	ePgn		: EN_PgnIdx;										// Parameter Group Index
	atonPgn		: ARRAY[EN_PgnIdx.Eec1..EN_PgnIdx.Dm1] OF TON;		// Timeout Per Parameter Group
	abMsgBuf	: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE;	// Single-Frame Message for the Queue
	eByte		: EN_CanByte;										// Payload Byte
	uiPos		: UINT;												// Position In the Single-Frame Message
	
END_VAR


// --- Cycle Start ---

refCfg REF= PVL_ChassisIfCfg.g_stActive;

GVL_J1939Rx.g_usiMsgCount				:= USINT#0;
GVL_J1939Rx.g_stRxDiag.xTpAbortEvent	:= FALSE;

FOR ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	GVL_J1939Rx.g_astPgnRx[ePgn].xNewData := FALSE;
	
END_FOR



// --- Port ---

IF GVL_CanPort.g_itfPort <> 0 THEN
	
	// Open on Start and After A Bitrate Change
	IF NOT xOpened OR (eBitrateOpen <> refCfg.eBitrate) THEN
		
		xOpened := GVL_CanPort.g_itfPort.Open(
			i_eBitrate	:= refCfg.eBitrate);
		
		eBitrateOpen := refCfg.eBitrate;
		
	END_IF
	
	xBusOk := xOpened AND GVL_CanPort.g_itfPort.IsBusOk;
	
ELSE
	
	xOpened	:= FALSE;
	xBusOk	:= FALSE;
	
END_IF

GVL_J1939Rx.g_stRxDiag.xBusOk := xBusOk;



// --- Drain the Port ---

// Bounded Loop: At Most c_uiMaxFramesPerCycle Frames, the Rest Waits for the Next Cycle
uiFrames	:= UINT#0;
xGotFrame	:= xBusOk;

WHILE xGotFrame AND (uiFrames < GVL_J1939Const.c_uiMaxFramesPerCycle) DO
	
	xGotFrame := GVL_CanPort.g_itfPort.ReadFrame(
		io_stFrame	:= stFrame);
	
	IF xGotFrame THEN
		
		uiFrames := uiFrames + UINT#1;
		ProcessFrame();
		
	END_IF
	
END_WHILE

GVL_J1939Rx.g_stRxDiag.uiFramesLastCycle	:= uiFrames;
GVL_J1939Rx.g_stRxDiag.udiFramesTotal		:= GVL_J1939Rx.g_stRxDiag.udiFramesTotal + UINT_TO_UDINT(uiFrames);
GVL_J1939Rx.g_stRxDiag.xRxBacklog			:= uiFrames >= GVL_J1939Const.c_uiMaxFramesPerCycle;



// --- Transport Protocol Timeouts ---

FOR eSlot := EN_TpSlot.Slot1 TO EN_TpSlot.Slot4 DO
	
	afbTp[eSlot]();
	
	FinishSession(
		i_eSlot	:= eSlot);
	
END_FOR



// --- Parameter Group Supervision ---

FOR ePgn := EN_PgnIdx.Eec1 TO EN_PgnIdx.Dm1 DO
	
	// The Timer Restarts on Every Accepted Frame
	atonPgn[ePgn](
		IN	:= refCfg.astPgn[ePgn].xEnable AND NOT GVL_J1939Rx.g_astPgnRx[ePgn].xNewData,
		PT	:= refCfg.astPgn[ePgn].tTimeout);
	
	IF NOT refCfg.astPgn[ePgn].xEnable THEN
		
		GVL_J1939Rx.g_astPgnRx[ePgn].eState := EN_PgnState.Disabled;
		
	ELSIF GVL_J1939Rx.g_astPgnRx[ePgn].xNewData THEN
		
		GVL_J1939Rx.g_astPgnRx[ePgn].eState := EN_PgnState.Ok;
		
	ELSIF atonPgn[ePgn].Q THEN
		
		GVL_J1939Rx.g_astPgnRx[ePgn].eState := EN_PgnState.Timeout;
		
	ELSIF GVL_J1939Rx.g_astPgnRx[ePgn].eState = EN_PgnState.Disabled THEN
		
		GVL_J1939Rx.g_astPgnRx[ePgn].eState := EN_PgnState.WaitFirst;
		
	END_IF
	
END_FOR
