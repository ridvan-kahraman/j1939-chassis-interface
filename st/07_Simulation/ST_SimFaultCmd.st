(*==============================================================================
	Name		: ST_SimFaultCmd
	Brief		: Fault Injection Switches of the Chassis Simulation
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Fault Injection Switches of the Chassis Simulation

TYPE ST_SimFaultCmd :
STRUCT
	
	xDropEec1			: BOOL;	// EEC1 Not Sent
	xDropCcvs1			: BOOL;	// CCVS1 Not Sent
	xBusOff				: BOOL;	// Port Reports Bus Off
	xRogueSender		: BOOL;	// EEC1 Also Sent From Source 1 With Other Values
	xSpeedNotAvailable	: BOOL;	// Vehicle Speed Bytes 16#FF 16#FF
	xRpmError			: BOOL;	// Engine Speed In the Error Range
	xDm1Single			: BOOL;	// One Active DTC In A Single Frame
	xDm1Multi			: BOOL;	// Three Active DTCs Through BAM
	xBamLostPacket		: BOOL;	// Second TP.DT Packet Not Sent
	xFrameBurst			: BOOL;	// 100 Extra Frames In One Cycle
	
END_STRUCT
END_TYPE
