(*==============================================================================
	Name		: AR_CanData
	Brief		: CAN Frame Data Bytes 1 to 8
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// CAN Frame Data Bytes 1 to 8

TYPE AR_CanData : ARRAY[EN_CanByte.Byte1..EN_CanByte.Byte8] OF BYTE;
END_TYPE
