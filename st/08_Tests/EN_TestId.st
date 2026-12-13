(*==============================================================================
	Name		: EN_TestId
	Brief		: Test Cases of the Test Runner
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Test Cases of the Test Runner

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TestId :
(
	
	None				:=	0,	// No Test
	ParseIdPdu2			:=	1,	// Identifier Parse, PDU2
	ParseIdPdu1			:=	2,	// Identifier Parse, PDU1 With Destination
	BuildParseRoundTrip	:=	3,	// Identifier Build and Parse Give the Same Fields
	Extract16Bit		:=	4,	// 16-Bit Intel Value
	Extract2Bit			:=	5,	// 2-Bit Field
	Extract5Bit			:=	6,	// 5-Bit Field
	ExtractBit56		:=	7,	// 8-Bit Field at Bit 56
	ClassifyNa8			:=	8,	// 8-Bit Not Available
	ClassifyErr16		:=	9,	// 16-Bit Error Indicator
	ClassifyNa2			:=	10,	// 2-Bit Not Available
	ClassifyReserved8	:=	11,	// 8-Bit Reserved Value Reads As Error
	Dm1NoDtc			:=	12,	// DM1 Without Active DTC
	Dm1OneDtc			:=	13,	// DM1 With One DTC
	BamThreeDtc			:=	14,	// Three DTCs Through BAM
	BamSeqGap			:=	15,	// BAM Sequence Gap Aborts the Session
	SaFilterReject		:=	16,	// Source Filter Rejects A Foreign Sender
	TimeoutHoldLast		:=	17,	// Timeout With HoldLast
	TimeoutUseDefault	:=	18,	// Timeout With UseDefault
	TimeoutSetInvalid	:=	19,	// Timeout With SetInvalid
	PermitSpeedHigh		:=	20,	// Permit Blocked by Vehicle Speed
	PermitParkBrake		:=	21,	// Permit Blocked by the Parking Brake
	PermitDataLost		:=	22,	// Permit Blocked by A Lost Parameter Group
	CfgInvalidRejected	:=	23	// Invalid Edit Copy Is Not Applied
	
)USINT;
END_TYPE
