(*==============================================================================
	Name		: RunUnitTests
	Brief		: Unit Tests on Identifier, Bit Field, State, DM1 and BAM Functions
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Unit Tests on Identifier, Bit Field, State, DM1 and BAM Functions

METHOD PRIVATE RunUnitTests

VAR
	
	l_udiValue	: UDINT;		// Function Result
	l_eState	: EN_SpnState;	// Value State Result
	
END_VAR


// --- Identifier ---

// EEC1, Priority 6, Source 0
stId := FN_J1939ParseId(
	i_udiId	:= UDINT#16#18F00400);

xPass := (stId.usiPriority = USINT#6) AND (stId.udiPgn = UDINT#61444) AND (stId.usiSa = USINT#0) AND (stId.usiDa = USINT#255) AND NOT stId.xPdu1;

Report(
	i_eTest	:= EN_TestId.ParseIdPdu2,
	i_xPass	:= xPass);

// Request PGN 59904 to Destination 128 From Source 23
stId := FN_J1939ParseId(
	i_udiId	:= UDINT#16#18EA8017);

xPass := (stId.usiPriority = USINT#6) AND (stId.udiPgn = UDINT#59904) AND (stId.usiSa = USINT#23) AND (stId.usiDa = USINT#128) AND stId.xPdu1;

Report(
	i_eTest	:= EN_TestId.ParseIdPdu1,
	i_xPass	:= xPass);

// EEC1 Priority 3 Source 0 = 16#0CF00400
l_udiValue := FN_J1939BuildId(
	i_usiPriority	:= USINT#3,
	i_udiPgn		:= UDINT#61444,
	i_usiSa			:= USINT#0);

xPass := l_udiValue = UDINT#16#0CF00400;

// TP.CM to Global, Priority 7, Source 0 = 16#1CECFF00
l_udiValue := FN_J1939BuildId(
	i_usiPriority	:= USINT#7,
	i_udiPgn		:= UDINT#60416,
	i_usiDa			:= USINT#255,
	i_usiSa			:= USINT#0);

xPass := xPass AND (l_udiValue = UDINT#16#1CECFF00);

// PDU1 to Destination 128 Parses Back to the Same Fields
l_udiValue := FN_J1939BuildId(
	i_usiPriority	:= USINT#7,
	i_udiPgn		:= UDINT#60416,
	i_usiDa			:= USINT#128,
	i_usiSa			:= USINT#23);

stId := FN_J1939ParseId(
	i_udiId	:= l_udiValue);

xPass := xPass AND (stId.udiPgn = UDINT#60416) AND (stId.usiDa = USINT#128) AND (stId.usiSa = USINT#23) AND (stId.usiPriority = USINT#7);

Report(
	i_eTest	:= EN_TestId.BuildParseRoundTrip,
	i_xPass	:= xPass);



// --- Bit Field ---

// Engine Speed 1500 (rpm) = Raw 12000 = Bytes 4-5 16#E0 16#2E
abData						:= abZero;
abData[EN_CanByte.Byte4]	:= BYTE#16#E0;
abData[EN_CanByte.Byte5]	:= BYTE#16#2E;

l_udiValue := FN_SpnExtract(
	i_abData		:= abData,
	i_uiStartBit	:= UINT#24,
	i_usiBitLen		:= USINT#16);

Report(
	i_eTest	:= EN_TestId.Extract16Bit,
	i_xPass	:= l_udiValue = UDINT#12000);

// Byte 1 = 2#1111_0111: Bits 3-4 = 1
abData						:= abZero;
abData[EN_CanByte.Byte1]	:= BYTE#16#F7;

l_udiValue := FN_SpnExtract(
	i_abData		:= abData,
	i_uiStartBit	:= UINT#2,
	i_usiBitLen		:= USINT#2);

Report(
	i_eTest	:= EN_TestId.Extract2Bit,
	i_xPass	:= l_udiValue = UDINT#1);

// Byte 7 = 16#E5: Bits 1-5 = 5
abData						:= abZero;
abData[EN_CanByte.Byte7]	:= BYTE#16#E5;

l_udiValue := FN_SpnExtract(
	i_abData		:= abData,
	i_uiStartBit	:= UINT#48,
	i_usiBitLen		:= USINT#5);

Report(
	i_eTest	:= EN_TestId.Extract5Bit,
	i_xPass	:= l_udiValue = UDINT#5);

// Byte 8 = 237 (Coolant Level 94.8 %)
abData						:= abZero;
abData[EN_CanByte.Byte8]	:= BYTE#16#ED;

l_udiValue := FN_SpnExtract(
	i_abData		:= abData,
	i_uiStartBit	:= UINT#56,
	i_usiBitLen		:= USINT#8);

Report(
	i_eTest	:= EN_TestId.ExtractBit56,
	i_xPass	:= l_udiValue = UDINT#237);



// --- Value States ---

l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#255,
	i_usiBitLen	:= USINT#8);

Report(
	i_eTest	:= EN_TestId.ClassifyNa8,
	i_xPass	:= l_eState = EN_SpnState.NotAvailable);

l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#16#FE10,
	i_usiBitLen	:= USINT#16);

Report(
	i_eTest	:= EN_TestId.ClassifyErr16,
	i_xPass	:= l_eState = EN_SpnState.Error);

// 2 Bits: 3 = Not Available, 2 = Error, 1 = Valid
l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#3,
	i_usiBitLen	:= USINT#2);

xPass := l_eState = EN_SpnState.NotAvailable;

l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#2,
	i_usiBitLen	:= USINT#2);

xPass := xPass AND (l_eState = EN_SpnState.Error);

l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#1,
	i_usiBitLen	:= USINT#2);

xPass := xPass AND (l_eState = EN_SpnState.Valid);

Report(
	i_eTest	:= EN_TestId.ClassifyNa2,
	i_xPass	:= xPass);

// 8 Bits: 252 Is Reserved and Reads As Error, 250 Is Valid
l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#252,
	i_usiBitLen	:= USINT#8);

xPass := l_eState = EN_SpnState.Error;

l_eState := FN_SpnClassify(
	i_udiRaw	:= UDINT#250,
	i_usiBitLen	:= USINT#8);

xPass := xPass AND (l_eState = EN_SpnState.Valid);

Report(
	i_eTest	:= EN_TestId.ClassifyReserved8,
	i_xPass	:= xPass);



// --- DM1 ---

fbDm1Test.Load(
	i_usiSa		:= USINT#0,
	i_uiLen		:= UINT#8,
	i_abData	:= c_abDm1None);

fbDm1Test(
	i_xEnable		:= TRUE,
	i_tSrcTimeout	:= T#10S,
	i_xLogEnable	:= FALSE);

xPass	:= (fbDm1Test.o_stStatus.usiDtcCount = USINT#0) AND (fbDm1Test.o_stStatus.usiSrcCount = USINT#1);
xPass	:= xPass AND (fbDm1Test.o_stStatus.eAmber = EN_LampState.Off) AND (fbDm1Test.o_stStatus.eRedStop = EN_LampState.Off);

Report(
	i_eTest	:= EN_TestId.Dm1NoDtc,
	i_xPass	:= xPass);

fbDm1Test.Load(
	i_usiSa		:= USINT#0,
	i_uiLen		:= UINT#8,
	i_abData	:= c_abDm1One);

fbDm1Test(
	i_xEnable		:= TRUE,
	i_tSrcTimeout	:= T#10S,
	i_xLogEnable	:= FALSE);

xPass := (fbDm1Test.o_stStatus.usiDtcCount = USINT#1) AND (fbDm1Test.o_stStatus.eAmber = EN_LampState.On);

xPass := xPass AND FindDtc(
	i_udiSpn	:= UDINT#110,
	i_usiFmi	:= USINT#16);

Report(
	i_eTest	:= EN_TestId.Dm1OneDtc,
	i_xPass	:= xPass);



// --- Transport Protocol BAM ---

// Three DTCs In 14 Bytes, 2 Packets; the Same Source Replaces Its Earlier DTC
xStarted := fbTpTest.Start(
	i_usiSa			:= USINT#0,
	i_udiPgn		:= GVL_J1939Const.c_udiPgnDm1,
	i_uiSize		:= UINT#14,
	i_usiPackets	:= USINT#2);

fbTpTest.AddData(
	i_abData	:= c_abTpDt1);

fbTpTest.AddData(
	i_abData	:= c_abTpDt2);

xPass := xStarted AND (fbTpTest.o_eState = EN_TpState.Complete) AND (fbTpTest.o_uiLen = UINT#14);

fbDm1Test.Load(
	i_usiSa		:= fbTpTest.o_usiSa,
	i_uiLen		:= fbTpTest.o_uiLen,
	i_abData	:= fbTpTest.o_abBuf);

fbDm1Test(
	i_xEnable		:= TRUE,
	i_tSrcTimeout	:= T#10S,
	i_xLogEnable	:= FALSE);

fbTpTest.Release();

xPass := xPass AND (fbDm1Test.o_stStatus.usiDtcCount = USINT#3) AND (fbDm1Test.o_stStatus.eRedStop = EN_LampState.On);

xPass := xPass AND FindDtc(
	i_udiSpn	:= UDINT#100,
	i_usiFmi	:= USINT#1);

xPass := xPass AND FindDtc(
	i_udiSpn	:= UDINT#520200,
	i_usiFmi	:= USINT#2);

xPass := xPass AND FindDtc(
	i_udiSpn	:= UDINT#94,
	i_usiFmi	:= USINT#18);

xPass := xPass AND NOT FindDtc(
	i_udiSpn	:= UDINT#110,
	i_usiFmi	:= USINT#16);

Report(
	i_eTest	:= EN_TestId.BamThreeDtc,
	i_xPass	:= xPass);

// Sequence 3 After Sequence 1 Aborts the Session
xStarted := fbTpTest.Start(
	i_usiSa			:= USINT#0,
	i_udiPgn		:= GVL_J1939Const.c_udiPgnDm1,
	i_uiSize		:= UINT#14,
	i_usiPackets	:= USINT#2);

fbTpTest.AddData(
	i_abData	:= c_abTpDt1);

fbTpTest.AddData(
	i_abData	:= c_abTpDt3);

xPass := xStarted AND (fbTpTest.o_eState = EN_TpState.Aborted);
fbTpTest.Release();

Report(
	i_eTest	:= EN_TestId.BamSeqGap,
	i_xPass	:= xPass);
