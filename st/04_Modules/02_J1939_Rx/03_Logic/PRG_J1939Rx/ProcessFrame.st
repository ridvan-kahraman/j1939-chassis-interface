(*==============================================================================
	Name		: ProcessFrame
	Brief		: Filter and Dispatch the Frame In Work
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Filter and Dispatch the Frame In Work

METHOD PRIVATE ProcessFrame


// --- Identifier and Destination Filter ---

// 11-Bit Frames Are Not J1939
IF stFrame.xExtended THEN
	
	stId := FN_J1939ParseId(
		i_udiId	:= stFrame.udiId);
	
	// PDU1 Only When Addressed to Us or to All
	IF	NOT stId.xPdu1									OR
		(stId.usiDa = GVL_J1939Const.c_usiGlobalAddr)	OR
		(stId.usiDa = refCfg.usiOwnAddr)				THEN
		
		// --- Dispatch ---
		
		IF stId.udiPgn = GVL_J1939Const.c_udiPgnTpCm THEN
			
			HandleTpCm();
			
		ELSIF stId.udiPgn = GVL_J1939Const.c_udiPgnTpDt THEN
			
			HandleTpDt();
			
		ELSE
			
			HandleSingle();
			
		END_IF
		
	END_IF
	
END_IF
