(*==============================================================================
	Name		: FN_LogEventText
	Brief		: Text of An Event Log Entry
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Text of An Event Log Entry

FUNCTION FN_LogEventText : STRING(60)

VAR_INPUT
	
	i_stEntry	: ST_LogEntry;	// Event Log Entry
	
END_VAR

VAR
	
	l_sDtc	: STRING(40);	// DTC As SPN, FMI and Source Address
	
END_VAR


// --- DTC ---

l_sDtc	:= CONCAT('SPN ', UDINT_TO_STRING(i_stEntry.udiSpn));
l_sDtc	:= CONCAT(CONCAT(l_sDtc, ' FMI '), USINT_TO_STRING(i_stEntry.usiFmi));
l_sDtc	:= CONCAT(CONCAT(l_sDtc, ' SA '), USINT_TO_STRING(i_stEntry.usiSa));



// --- Text ---

CASE i_stEntry.eEvent OF
	
	EN_LogEvent.PgnTimeout:
		
		FN_LogEventText := CONCAT(FN_PgnText(i_ePgn := i_stEntry.ePgn), ' Timeout');
		
	EN_LogEvent.PgnRecovered:
		
		FN_LogEventText := CONCAT(FN_PgnText(i_ePgn := i_stEntry.ePgn), ' Received Again');
		
	EN_LogEvent.DtcActive:
		
		FN_LogEventText := CONCAT('DTC Active: ', l_sDtc);
		
	EN_LogEvent.DtcCleared:
		
		FN_LogEventText := CONCAT('DTC Cleared: ', l_sDtc);
		
	EN_LogEvent.PermitLost:
		
		FN_LogEventText := CONCAT('Permit Lost: ', FN_PermitBlockText(i_eBlock := i_stEntry.eBlock));
		
	EN_LogEvent.PermitGiven:
		
		FN_LogEventText := 'Permit Given';
		
	EN_LogEvent.BusOff:
		
		FN_LogEventText := 'CAN Bus Off';
		
	EN_LogEvent.TpAborted:
		
		FN_LogEventText := 'BAM Session Aborted';
		
	EN_LogEvent.CfgDefaultsLoaded:
		
		FN_LogEventText := 'Configuration Invalid, Defaults Loaded';
	
ELSE
	
	FN_LogEventText := '';
	
END_CASE
