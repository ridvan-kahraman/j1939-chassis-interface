(*==============================================================================
	Name		: PRG_CfgManager
	Brief		: Validate, Load Defaults and Apply the Edit Copy
--------------------------------------------------------------------------------
	Project		: J1939 Chassis Interface
	Version		: v1.0.0
	Date		: 2026-12-13
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (IGNI Code)
==============================================================================*)

/// Validate, Load Defaults and Apply the Edit Copy

(*
	The Active Configuration Is Never Invalid: An Invalid Active Set Is Replaced by the Defaults,
	and Only A Valid Edit Copy Is Applied.
*)

PROGRAM PRG_CfgManager

VAR
	
	// Start
	xInitDone	: BOOL;	// Edit Copy Filled From the Active Set
	
END_VAR


// --- Operator Commands ---

GVL_Cfg.g_xDefaultsLoaded := FALSE;

IF GVL_Hmi.g_stCmd.xLoadDefaults THEN
	
	GVL_Cfg.g_stEdit := GVL_ChassisIfCfgDflt.c_stCfg;
	
END_IF

IF GVL_Hmi.g_stCmd.xApplyCfg THEN
	
	IF FN_ValChassisIfCfg(i_stCfg := GVL_Cfg.g_stEdit) THEN
		
		PVL_ChassisIfCfg.g_stActive	:= GVL_Cfg.g_stEdit;
		GVL_Cfg.g_xApplyRejected	:= FALSE;
		
	ELSE
		
		GVL_Cfg.g_xApplyRejected := TRUE;
		
	END_IF
	
END_IF



// --- Active Configuration ---

// First Start: the Persistent Set Is Empty and Fails the Check
GVL_Cfg.g_xCfgValid := FN_ValChassisIfCfg(
	i_stCfg	:= PVL_ChassisIfCfg.g_stActive);

IF NOT GVL_Cfg.g_xCfgValid THEN
	
	PVL_ChassisIfCfg.g_stActive	:= GVL_ChassisIfCfgDflt.c_stCfg;
	GVL_Cfg.g_xDefaultsLoaded	:= TRUE;
	
	GVL_Cfg.g_xCfgValid := FN_ValChassisIfCfg(
		i_stCfg	:= PVL_ChassisIfCfg.g_stActive);
	
END_IF

IF NOT xInitDone THEN
	
	GVL_Cfg.g_stEdit	:= PVL_ChassisIfCfg.g_stActive;
	xInitDone			:= TRUE;
	
END_IF
