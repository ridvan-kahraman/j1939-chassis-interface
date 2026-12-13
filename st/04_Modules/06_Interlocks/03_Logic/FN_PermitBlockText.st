(*==============================================================================
	Name		: FN_PermitBlockText
	Brief		: Text of A Permit Block Reason
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Text of A Permit Block Reason

FUNCTION FN_PermitBlockText : STRING(40)

VAR_INPUT
	
	i_eBlock	: EN_PermitBlock;	// Block Reason
	
END_VAR


// --- Text ---

CASE i_eBlock OF
	
	EN_PermitBlock.None:
		
		FN_PermitBlockText := 'No Block';
		
	EN_PermitBlock.InvalidCfg:
		
		FN_PermitBlockText := 'Config Not Valid';
		
	EN_PermitBlock.SpeedNotValid:
		
		FN_PermitBlockText := 'Speed Not Valid';
		
	EN_PermitBlock.SpeedHigh:
		
		FN_PermitBlockText := 'Speed Too High';
		
	EN_PermitBlock.RpmNotValid:
		
		FN_PermitBlockText := 'Rpm Not Valid';
		
	EN_PermitBlock.RpmLow:
		
		FN_PermitBlockText := 'Rpm Too Low';
		
	EN_PermitBlock.RpmHigh:
		
		FN_PermitBlockText := 'Rpm Too High';
		
	EN_PermitBlock.ParkBrakeNotValid:
		
		FN_PermitBlockText := 'Park Brake Not Valid';
		
	EN_PermitBlock.ParkBrakeNotSet:
		
		FN_PermitBlockText := 'Park Brake Not Set';
		
	EN_PermitBlock.PtoNotValid:
		
		FN_PermitBlockText := 'PTO Not Valid';
		
	EN_PermitBlock.PtoNotActive:
		
		FN_PermitBlockText := 'PTO Not Active';
	
ELSE
	
	FN_PermitBlockText := 'Unknown Reason';
	
END_CASE
