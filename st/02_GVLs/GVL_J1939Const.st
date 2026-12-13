(*==============================================================================
	Name		: GVL_J1939Const
	Brief		: Fixed J1939 Numbers and Buffer Sizes
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Fixed J1939 Numbers and Buffer Sizes

{attribute 'qualified_only'}

VAR_GLOBAL CONSTANT
	
	// J1939 Numbers
	c_usiGlobalAddr		: USINT := 255;		// Global Destination Address
	c_udiPgnTpCm		: UDINT := 60416;	// TP.CM Transport Protocol Connection Management
	c_udiPgnTpDt		: UDINT := 60160;	// TP.DT Transport Protocol Data Transfer
	c_udiPgnDm1			: UDINT := 65226;	// DM1 Active Diagnostic Trouble Codes
	c_bTpCtrlBam		: BYTE := 16#20;	// TP.CM Control Byte of A BAM
	c_tTpPacketTimeout	: TIME := T#750MS;	// Max Gap Between Two BAM Packets (J1939-21 T1)
	
	// Buffer Sizes
	c_uiTpMaxBytes			: UINT := 128;	// Longest Reassembled Message In Bytes
	c_usiDtcMax				: USINT := 16;	// Entries In the Active DTC List
	c_usiDm1SrcMax			: USINT := 4;	// ECUs Tracked by the DM1 Decoder
	c_usiMsgQueueSize		: USINT := 4;	// Multi-Byte Messages Handed Over Per Cycle
	c_uiMaxFramesPerCycle	: UINT := 64;	// Frames Read From the Port Per Cycle
	c_uiSimRxCapacity		: UINT := 256;	// Receive Buffer of the Simulated Port
	c_uiLogCapacity			: UINT := 128;	// Event Log Capacity
	c_usiLogViewSize		: USINT := 8;	// Log Entries Shown on the HMI
	
END_VAR
