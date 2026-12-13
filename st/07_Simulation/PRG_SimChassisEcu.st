(*==============================================================================
	Name		: PRG_SimChassisEcu
	Brief		: Simulated Chassis ECUs Sending J1939 Frames Into the Simulated Port
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Simulated Chassis ECUs Sending J1939 Frames Into the Simulated Port

(*
	Engine (Source 0): EEC1 20 ms, ET1 1 s, EFL/P1 500 ms, DM1 1 s. Instrument Cluster (Source 23): CCVS1 100 ms.
	The 60 s Drive Profile: Parked (0 to 5 s), PTO Work (5 to 20 s), PTO Off (20 to 25 s), Park Brake Released (25 to 27 s),
	Drive (27 to 45 s), Stopped (45 to 55 s), Park Brake Set (55 to 60 s).
	Fault Injection Through GVL_Sim.g_stSimFault.
*)

PROGRAM PRG_SimChassisEcu

VAR
	
	// Timing
	tNow			: TIME;	// Time of This Cycle
	xStarted		: BOOL;	// Start Times Set
	tProfileStart	: TIME;	// Start of the Drive Profile
	tLastEec1		: TIME;	// Last EEC1
	tLastCcvs1		: TIME;	// Last CCVS1
	tLastEt1		: TIME;	// Last ET1
	tLastEflp1		: TIME;	// Last EFL/P1
	tLastDm1		: TIME;	// Last DM1 or TP.CM
	tLastBam		: TIME;	// Last TP.DT
	
	// Vehicle State
	rProfileS	: REAL;			// Time In the Drive Profile (s)
	rDriveS		: REAL;			// Time In the Drive Phase (s)
	rSpeed		: REAL;			// Vehicle Speed (km/h)
	rRpm		: REAL;			// Engine Speed (rpm)
	xParkBrake	: BOOL;			// Parking Brake Set
	xBrake		: BOOL;			// Service Brake Pressed
	xClutch		: BOOL;			// Clutch Pressed
	usiPto		: USINT;		// PTO Governor State (0 = Off, 5 = Set)
	rCoolant	: REAL := 60.0;	// Coolant Temperature (degC)
	
	// Frame Building
	abData		: AR_CanData;	// Payload of the Next Frame
	uiRaw		: UINT;			// Raw Value of A 16-Bit Field
	usiBamNext	: USINT;		// Next TP.DT Sequence Number (0 = No Session)
	uiPos		: UINT;			// Byte Position In the BAM Message
	eByte		: EN_CanByte;	// Payload Byte
	rtBurst		: R_TRIG;		// Frame Burst Switch Edge
	uiBurst		: UINT;			// Burst Frame Counter
	
END_VAR

VAR CONSTANT
	
	// DM1 With Three DTCs: Red Stop and Amber Lamps; SPN 100 FMI 1, SPN 520200 FMI 2, SPN 94 FMI 18
	c_uiDm1MultiLen			: UINT := 14;																																							// Message Length In Bytes (2 + 3 x 4)
	c_usiDm1MultiPackets	: USINT := 2;																																							// TP.DT Packets
	c_abDm1Multi			: ARRAY[1..GVL_J1939Const.c_uiTpMaxBytes] OF BYTE := [16#14, 16#FF, 16#64, 16#00, 16#01, 16#02, 16#08, 16#F0, 16#E2, 16#01, 16#5E, 16#00, 16#12, 16#03, 114(16#FF)];	// Message Bytes, Padded
	
END_VAR


// --- Simulated Port and Start Times ---

GVL_CanPort.g_fbSimPort(
	i_xBusOff	:= GVL_Sim.g_stSimFault.xBusOff);

tNow := TIME();

IF NOT xStarted THEN
	
	tProfileStart	:= tNow;
	tLastEec1		:= tNow;
	tLastCcvs1		:= tNow;
	tLastEt1		:= tNow;
	tLastEflp1		:= tNow;
	tLastDm1		:= tNow;
	tLastBam		:= tNow;
	xStarted		:= TRUE;
	
END_IF



// --- Drive Profile ---

IF GVL_Sim.g_xProfileRun THEN
	
	rProfileS	:= UDINT_TO_REAL(TIME_TO_UDINT(tNow - tProfileStart) MOD UDINT#60000) / REAL#1000.0;
	rSpeed		:= REAL#0.0;
	rRpm		:= REAL#700.0;
	usiPto		:= USINT#0;
	xBrake		:= FALSE;
	xClutch		:= FALSE;
	
	IF rProfileS < REAL#5.0 THEN
		
		// Parked, Engine Idle
		xParkBrake := TRUE;
		
	ELSIF rProfileS < REAL#20.0 THEN
		
		// PTO Work: Engine Speed Rises to 1500 (rpm) In 2 (s)
		xParkBrake	:= TRUE;
		usiPto		:= USINT#5;
		rRpm		:= REAL#700.0 + MIN(rProfileS - REAL#5.0, REAL#2.0) * REAL#400.0;
		
	ELSIF rProfileS < REAL#25.0 THEN
		
		// PTO Off, Engine Back to Idle
		xParkBrake := TRUE;
		
	ELSIF rProfileS < REAL#27.0 THEN
		
		// Parking Brake Released
		xParkBrake := FALSE;
		
	ELSIF rProfileS < REAL#45.0 THEN
		
		// Drive: Up to 50 (km/h) In 8 (s), Hold 5 (s), Brake to Stop In 5 (s)
		xParkBrake	:= FALSE;
		rDriveS		:= rProfileS - REAL#27.0;
		xClutch		:= rDriveS < REAL#1.0;
		xBrake		:= (rDriveS >= REAL#13.0) AND (rDriveS < REAL#18.0);
		
		IF rDriveS < REAL#8.0 THEN
			
			rSpeed := rDriveS * REAL#6.25;
			
		ELSIF rDriveS < REAL#13.0 THEN
			
			rSpeed := REAL#50.0;
			
		ELSE
			
			rSpeed := MAX(REAL#0.0, (REAL#18.0 - rDriveS) * REAL#10.0);
			
		END_IF
		
		rRpm := REAL#700.0 + rSpeed * REAL#25.0;
		
	ELSIF rProfileS < REAL#55.0 THEN
		
		// Stopped, Parking Brake Not Set
		xParkBrake := FALSE;
		
	ELSE
		
		// Parking Brake Set Again
		xParkBrake := TRUE;
		
	END_IF
	
ELSE
	
	// Manual Values From GVL_Sim
	rSpeed		:= GVL_Sim.g_rSpeedManual;
	rRpm		:= GVL_Sim.g_rRpmManual;
	xParkBrake	:= GVL_Sim.g_xParkBrakeManual;
	usiPto		:= GVL_Sim.g_usiPtoManual;
	xBrake		:= FALSE;
	xClutch		:= FALSE;
	
END_IF

// Engine Warms Up by 0.2 degC Per Second (10 ms Cycle)
rCoolant := MIN(rCoolant + REAL#0.002, REAL#88.0);



// --- EEC1 Every T#20MS (Engine, Source 0) ---

IF tNow - tLastEec1 >= T#20MS THEN
	
	tLastEec1 := tNow;
	
	IF NOT GVL_Sim.g_stSimFault.xDropEec1 THEN
		
		BuildEec1(
			i_rRpm		:= rRpm,
			i_xRpmError	:= GVL_Sim.g_stSimFault.xRpmError);
		
		SendFrame(
			i_usiPriority	:= USINT#3,
			i_udiPgn		:= UDINT#61444,
			i_usiSa			:= USINT#0);
		
	END_IF
	
	// A Second Sender With Other Values (Must Be Rejected by the Source Filter)
	IF GVL_Sim.g_stSimFault.xRogueSender THEN
		
		BuildEec1(
			i_rRpm		:= REAL#3000.0,
			i_xRpmError	:= FALSE);
		
		SendFrame(
			i_usiPriority	:= USINT#3,
			i_udiPgn		:= UDINT#61444,
			i_usiSa			:= USINT#1);
		
	END_IF
	
END_IF



// --- CCVS1 Every T#100MS (Instrument Cluster, Source 23) ---

IF tNow - tLastCcvs1 >= T#100MS THEN
	
	tLastCcvs1 := tNow;
	
	IF NOT GVL_Sim.g_stSimFault.xDropCcvs1 THEN
		
		// Byte 1: Parking Brake In Bits 3-4, Other Fields Not Available
		abData[EN_CanByte.Byte1] := BYTE#16#F3 OR SHL(BOOL_TO_BYTE(xParkBrake), 2);
		
		// Bytes 2-3: Wheel-Based Vehicle Speed, 1/256 (km/h) Per Bit
		IF GVL_Sim.g_stSimFault.xSpeedNotAvailable THEN
			
			abData[EN_CanByte.Byte2]	:= BYTE#16#FF;
			abData[EN_CanByte.Byte3]	:= BYTE#16#FF;
			
		ELSE
			
			uiRaw						:= REAL_TO_UINT(rSpeed * REAL#256.0);
			abData[EN_CanByte.Byte2]	:= UINT_TO_BYTE(uiRaw);
			abData[EN_CanByte.Byte3]	:= WORD_TO_BYTE(SHR(UINT_TO_WORD(uiRaw), 8));
			
		END_IF
		
		// Byte 4: Brake Switch In Bits 5-6, Clutch Switch In Bits 7-8; Byte 7: PTO Governor State In Bits 1-5
		abData[EN_CanByte.Byte4]	:= BYTE#16#0F OR SHL(BOOL_TO_BYTE(xBrake), 4) OR SHL(BOOL_TO_BYTE(xClutch), 6);
		abData[EN_CanByte.Byte5]	:= BYTE#16#FF;
		abData[EN_CanByte.Byte6]	:= BYTE#16#FF;
		abData[EN_CanByte.Byte7]	:= BYTE#16#E0 OR (USINT_TO_BYTE(usiPto) AND BYTE#16#1F);
		abData[EN_CanByte.Byte8]	:= BYTE#16#FF;
		
		SendFrame(
			i_usiPriority	:= USINT#6,
			i_udiPgn		:= UDINT#65265,
			i_usiSa			:= USINT#23);
		
	END_IF
	
END_IF



// --- ET1 Every 1 s (Engine, Source 0) ---

IF tNow - tLastEt1 >= T#1S THEN
	
	tLastEt1 := tNow;
	
	// Byte 1: Coolant Temperature + 40; Bytes 3-4: Oil Temperature (5 degC Above Coolant), 0.03125 degC Per Bit, Offset -273
	uiRaw						:= REAL_TO_UINT((rCoolant + REAL#5.0 + REAL#273.0) / REAL#0.03125);
	abData[EN_CanByte.Byte1]	:= REAL_TO_BYTE(rCoolant + REAL#40.0);
	abData[EN_CanByte.Byte2]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte3]	:= UINT_TO_BYTE(uiRaw);
	abData[EN_CanByte.Byte4]	:= WORD_TO_BYTE(SHR(UINT_TO_WORD(uiRaw), 8));
	abData[EN_CanByte.Byte5]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte6]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte7]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte8]	:= BYTE#16#FF;
	
	SendFrame(
		i_usiPriority	:= USINT#6,
		i_udiPgn		:= UDINT#65262,
		i_usiSa			:= USINT#0);
	
END_IF



// --- EFL/P1 Every T#500MS (Engine, Source 0) ---

IF tNow - tLastEflp1 >= T#500MS THEN
	
	tLastEflp1 := tNow;
	
	// Byte 1: Fuel Pressure 4 kPa Per Bit; Byte 4: Oil Pressure 4 kPa Per Bit (Rises With Engine Speed); Byte 8: Coolant Level 0.4 % Per Bit
	abData[EN_CanByte.Byte1]	:= REAL_TO_BYTE(REAL#350.0 / REAL#4.0);
	abData[EN_CanByte.Byte2]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte3]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte4]	:= REAL_TO_BYTE((REAL#150.0 + rRpm / REAL#10.0) / REAL#4.0);
	abData[EN_CanByte.Byte5]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte6]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte7]	:= BYTE#16#FF;
	abData[EN_CanByte.Byte8]	:= REAL_TO_BYTE(REAL#95.0 / REAL#0.4);
	
	SendFrame(
		i_usiPriority	:= USINT#6,
		i_udiPgn		:= UDINT#65263,
		i_usiSa			:= USINT#0);
	
END_IF



// --- DM1 Every 1 s (Engine, Source 0) ---

IF tNow - tLastDm1 >= T#1S THEN
	
	tLastDm1 := tNow;
	
	IF GVL_Sim.g_stSimFault.xDm1Multi THEN
		
		// TP.CM BAM to Global: Size, Packets, Reserved, PGN 65226 (Intel)
		abData[EN_CanByte.Byte1]	:= GVL_J1939Const.c_bTpCtrlBam;
		abData[EN_CanByte.Byte2]	:= UINT_TO_BYTE(c_uiDm1MultiLen);
		abData[EN_CanByte.Byte3]	:= BYTE#16#00;
		abData[EN_CanByte.Byte4]	:= USINT_TO_BYTE(c_usiDm1MultiPackets);
		abData[EN_CanByte.Byte5]	:= BYTE#16#FF;
		abData[EN_CanByte.Byte6]	:= BYTE#16#CA;
		abData[EN_CanByte.Byte7]	:= BYTE#16#FE;
		abData[EN_CanByte.Byte8]	:= BYTE#16#00;
		
		SendFrame(
			i_usiPriority	:= USINT#7,
			i_udiPgn		:= GVL_J1939Const.c_udiPgnTpCm,
			i_usiSa			:= USINT#0);
		
		usiBamNext	:= USINT#1;
		tLastBam	:= tNow;
		
	ELSE
		
		IF GVL_Sim.g_stSimFault.xDm1Single THEN
			
			// Amber Lamp; SPN 110 FMI 16, Occurrence 1
			abData[EN_CanByte.Byte1]	:= BYTE#16#04;
			abData[EN_CanByte.Byte3]	:= BYTE#16#6E;
			abData[EN_CanByte.Byte4]	:= BYTE#16#00;
			abData[EN_CanByte.Byte5]	:= BYTE#16#10;
			abData[EN_CanByte.Byte6]	:= BYTE#16#01;
			
		ELSE
			
			// All Lamps Off, No Active DTC (SPN 0, FMI 0)
			abData[EN_CanByte.Byte1]	:= BYTE#16#00;
			abData[EN_CanByte.Byte3]	:= BYTE#16#00;
			abData[EN_CanByte.Byte4]	:= BYTE#16#00;
			abData[EN_CanByte.Byte5]	:= BYTE#16#00;
			abData[EN_CanByte.Byte6]	:= BYTE#16#00;
			
		END_IF
		
		abData[EN_CanByte.Byte2]	:= BYTE#16#FF;
		abData[EN_CanByte.Byte7]	:= BYTE#16#FF;
		abData[EN_CanByte.Byte8]	:= BYTE#16#FF;
		
		SendFrame(
			i_usiPriority	:= USINT#6,
			i_udiPgn		:= GVL_J1939Const.c_udiPgnDm1,
			i_usiSa			:= USINT#0);
		
	END_IF
	
END_IF



// --- TP.DT Packets Every T#50MS ---

IF (usiBamNext > USINT#0) AND (tNow - tLastBam >= T#50MS) THEN
	
	tLastBam := tNow;
	
	// Lost Packet Injection: the Second Packet Is Not Sent
	IF NOT (GVL_Sim.g_stSimFault.xBamLostPacket AND (usiBamNext = USINT#2)) THEN
		
		abData[EN_CanByte.Byte1]	:= USINT_TO_BYTE(usiBamNext);
		uiPos						:= (USINT_TO_UINT(usiBamNext) - UINT#1) * UINT#7;
		
		FOR eByte := EN_CanByte.Byte2 TO EN_CanByte.Byte8 DO
			
			uiPos := uiPos + UINT#1;
			
			// Bytes Behind the Message End Are Padding
			IF uiPos <= c_uiDm1MultiLen THEN
				
				abData[eByte] := c_abDm1Multi[uiPos];
				
			ELSE
				
				abData[eByte] := BYTE#16#FF;
				
			END_IF
			
		END_FOR
		
		SendFrame(
			i_usiPriority	:= USINT#7,
			i_udiPgn		:= GVL_J1939Const.c_udiPgnTpDt,
			i_usiSa			:= USINT#0);
		
	END_IF
	
	IF usiBamNext >= c_usiDm1MultiPackets THEN
		
		usiBamNext := USINT#0;
		
	ELSE
		
		usiBamNext := usiBamNext + USINT#1;
		
	END_IF
	
END_IF



// --- Frame Burst ---

// 100 Proprietary B Frames (PGN 65280) From Source 16#50 In One Cycle
rtBurst(
	CLK	:= GVL_Sim.g_stSimFault.xFrameBurst);

IF rtBurst.Q THEN
	
	FOR eByte := EN_CanByte.Byte1 TO EN_CanByte.Byte8 DO
		
		abData[eByte] := BYTE#16#00;
		
	END_FOR
	
	FOR uiBurst := UINT#1 TO UINT#100 DO
		
		SendFrame(
			i_usiPriority	:= USINT#6,
			i_udiPgn		:= UDINT#65280,
			i_usiSa			:= USINT#16#50);
		
	END_FOR
	
END_IF
