//Controls Main NPC Setup

// I like to keep options with the potential to be basic
basic_npc_params_default <- { name = "AS_NPC_Pilot", npc_model = IMC_SPECTRE_MODEL, npc_weapon = "random", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = { npc_map_change = "mp_nest2" } }
basic_npc_minimap_params_default <- { minimap_show = false, minimap_icon = "vgui/hud/coop/coop_ammo_locker_icon", minimap_scale = MINIMAP_LOADOUT_CRATE_SCALE }
//basic_npc_map_change_ship_default <- { name = "AS_MapChanger", npc_model = DROPSHIP_MODEL, npc_weapon = "", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5, npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( "mp_nest2" ), npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( "mp_nest2" ) }, detected_func = null, detected_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5 } }
//npc_basic_ship_params <- { name = "AS_NPC_DropShip", npc_model = DROPSHIP_MODEL, npc_weapon = "", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
//npc_map_change_humanoid_params <- { name = "AS_MapChanger_Pilot", npc_model = IMC_MALE_BR, npc_weapon = "random", for_titans = false, is_titan = false, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "CQB_Idle_Casual", npc_weapon = "models/weapons/car101/w_car101.mdl" }, interacted_func = null, interacted_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5, npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( "mp_nest2" ), npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( "mp_nest2" ) }, detected_func = null, detected_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5 } }
//npc_basic_titan_params <- { name = "AS_Auto_Titan", npc_model = OGRE_MODEL, npc_weapon = "random_titan", for_titans = true, is_titan = true, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "at_IDLE_2" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }

NPC_GUNARRAY_HUMAN <- [ "rspn101/w_rspn101", "car101/w_car101", "lmg_hemlok/w_lmg_hemlok", "at_rifle/w_at_rifle" ]
NPC_GUNARRAY_TITAN <- [ "xotbr16/w_xotbr16", "titan_rocket_launcher/titan_rocket_launcher", "thr_40mm/w_thr_40mm", "titan_sniper_rifle/w_titan_sniper_rifle" ]
//models/weapons/ is pre-included to be easier on dev

function main()
{
	Globalize( AS_AddNPCBasic )
	Globalize( AS_AddNPC_MapChanger )
	////////////////////////////Basic
	Globalize( AS_npc_static_basic_func )
	////////////////////////////Detect
	Globalize( AS_npc_map_changer_detected_func )
	////////////////////////////Interact
	Globalize( AS_npc_map_changer_interacted_func )
	////////////////////////////Misc
	Globalize( AS_save_player_data )
	Globalize( AS_change_map )
}

// I'd use the basic params for other things like adding guns if needed

function AS_AddNPCBasic( team, origin, angles, required_params = basic_npc_params_default, minimap_params = basic_npc_minimap_params_default )
{
	local npcCount = GetScriptManagedEntArray( level.entityAllStarEntArray ).len()
	local npc = CreatePropDynamic( required_params.npc_model, origin, angles, 6 )
	npc.SetName( required_params.name )
	npc.SetTeam( team )

	//required_params.basic_params.for_titans <- required_params.for_titans
	if ( required_params.is_titan )
		AS_AddNPCTitanHatch( npc, origin, angles, required_params.npc_model )

	if ( required_params.npc_weapon != ( "" || null ) )
		AS_AddNPCGunBasic( npc, origin, angles, required_params.npc_weapon )

	if ( required_params.basic_func != null )
	{
		thread required_params.basic_func( npc, required_params.basic_params )
	}

	AddToScriptManagedEntArray( level.entityAllStarEntArray, npc )

	if ( minimap_params.minimap_show )
	{
		npc.Minimap_SetDefaultMaterial( minimap_params.minimap_icon )
		npc.Minimap_SetObjectScale( minimap_params.minimap_scale )
		npc.Minimap_SetAlignUpright( true )
		npc.Minimap_AlwaysShow( TEAM_IMC, null )
		npc.Minimap_AlwaysShow( TEAM_MILITIA, null )
		npc.Minimap_SetFriendlyHeightArrow( true )
		npc.Minimap_SetZOrder( 5 )
		thread AS_LoadoutCrateMarkerThink( "NPC_Marker" + npcCount.tostring(), npc )
	}
	if ( required_params.interacted_func != null )
	{
		npc.SetUsable()
		if ( required_params.for_titans )
			npc.SetUsableByGroup( "titan" )
		else
			npc.SetUsableByGroup( "pilot" )
		npc.SetUsePrompts( required_params.interacted_params.npc_prompt_hold, required_params.interacted_params.npc_prompt_press )
		required_params.interacted_params.for_titans <- required_params.for_titans
		thread required_params.interacted_func( npc, required_params.interacted_params )
	}
	if ( required_params.detected_func != null )
	{
		required_params.detected_params.for_titans <- required_params.for_titans
		thread required_params.detected_func( npc, required_params.detected_params )
	}
}

function AS_AddNPC_MapChanger( team, origin, angles, map_name, required_params = basic_npc_params_default, wait_time = 5, detect_instead = false, minimap_params = basic_npc_minimap_params_default )
{
	local altered_params = required_params
	
	if ( detect_instead )
	{
		altered_params.detected_func = AS_npc_map_changer_detected_func
		altered_params.detected_params = { npc_map_change = map_name, npc_map_change_time = wait_time }
		AS_AddNPCBasic( team, origin, angles, altered_params, minimap_params )
		return
	}
	altered_params.interacted_func = AS_npc_map_changer_interacted_func
	altered_params.interacted_params = { npc_map_change = map_name, npc_map_change_time = wait_time, npc_prompt_press = "#MAP_CHANGE_PRESS" + AS_GetNewMapName( map_name ), npc_prompt_hold = "#MAP_CHANGE_HOLD" + AS_GetNewMapName( map_name ) }
	AS_AddNPCBasic( team, origin, angles, altered_params, minimap_params )
	return
}

function AS_AddNPCGunBasic( npc, origin, angles, npc_weapon )
{
	if ( npc_weapon == "random" )
		npc_weapon = AS_NPCRandomWeapon( NPC_GUNARRAY_HUMAN )
	else if ( npc_weapon == "random_titan" )
		npc_weapon = AS_NPCRandomWeapon( NPC_GUNARRAY_TITAN )
	npc.s.gun <- CreatePropDynamic( npc_weapon, origin, angles, 0 )
	npc.s.gun.SetParent( npc, "PROPGUN" )
}

function AS_AddNPCTitanHatch( npc, origin, angles, npc_model )
{
	/*
	local hatch_model = ""

	switch ( npc_model )
	{
		case ATLAS_MODEL:
			hatch_model = ATLAS_HATCH_PANEL
			break
		case OGRE_MODEL:
			hatch_model = OGRE_HATCH_PANEL
			break
		case STRYDER_MODEL:
			hatch_model = STRYDER_HATCH_PANEL
			break
		default:
			hatch_model = STRYDER_HATCH_PANEL
			break
	}
	*/

	if ( !( npc_model in level.hatchModels ) )
		return

	local hatch_model = level.hatchModels[ npc_model ]
	
	npc.s.hatch <- CreatePropDynamic( hatch_model, null, null, 0 )
	npc.s.hatch.SetParent( npc, "HATCH_PANEL" )
	//npc.s.hatch.NotSolid()
	npc.s.hatch.Anim_Play( "hatch_rodeo_panel_close_idle" )
}

function AS_NPCRandomWeapon( specified_weapons = NPC_GUNARRAY_HUMAN )
{
	return "models/weapons/" + Random( specified_weapons ) + ".mdl"
}

function AS_LoadoutCrateMarkerThink( marker, crate )
{
	crate.EndSignal( "OnDestroy" )
	crate.EndSignal( "OnDeath" )
	crate.EndSignal( "GameEnd" )

	OnThreadEnd(
		function() : ( marker )
		{
			ClearMarker( marker )
		}
	)

	while( 1 )
	{
		if ( GetGameState() <= eGameState.Prematch || GetGameState() == eGameState.Postmatch )
		{
			ClearMarker( marker )
			break
		}
		else
			SetMarker( marker, crate )

		level.ent.WaitSignal( "GameStateChange" )
	}
}

////////////////////////////////////////////////////////
//================NPC-BASIC-FUNCTIONS=================//
////////////////////////////////////////////////////////

function AS_npc_static_basic_func( npc, params ) // Background idle mfs, typically like human/titan
{
	PlayAnim( npc, params.npc_anim )
}

////////////////////////////////////////////////////////
//===============NPC-DETECTED-FUNCTIONS===============//
////////////////////////////////////////////////////////

function AS_npc_map_changer_detected_func( npc, params )
{
	npc.EndSignal( "OnDestroy" )
	npc.EndSignal( "GameEnd" )

	local distSqr
	local npcOrigin = npc.GetOrigin()
	local triggerDistSqr = 96 * 96

	local changing_maps = false

	while( true )
	{
		wait 1 // check every second
		local playerArray = GetLivingPlayers()
		foreach( player in playerArray )
		{
			if ( player != playerArray[0] )
				continue

			distSqr = DistanceSqr( npcOrigin, player.GetOrigin() )
			if ( distSqr <= triggerDistSqr && !changing_maps )
			{
				changing_maps = true
				//EventNotification( eEventNotifications.AS_ChangingMap, player )
				AS_change_map( params )
				break
			}
		}
	}
	//ServerCommand( "map " + params.npc_map_change )
}

////////////////////////////////////////////////////////
//==============NPC-INTERACTED-FUNCTIONS==============//
////////////////////////////////////////////////////////

function AS_npc_map_changer_interacted_func( npc, params )
{
	npc.EndSignal( "OnDestroy" )
	npc.EndSignal( "GameEnd" )

	local changing_maps = false

	while( true )
	{
		local results = npc.WaitSignal( "OnPlayerUse" )
		local player = results.activator

		if ( player.IsPlayer() && player == GetLivingPlayers()[0] && !changing_maps )
		{
			changing_maps = true
			//EventNotification( eEventNotifications.AS_ChangingMap, player )
			AS_change_map( params )
			break
		}
	}
}

////////////////////////////////////////////////////////
//=================NPC-MISC-FUNCTIONS=================//
////////////////////////////////////////////////////////

function AS_change_map( params )
{
	FlagClear( "GamePlaying" )
	level.ent.Signal( "GameEnd" )
	GameRules.EnterPostMatch()

	//if ( IsClient() )
		//AS_MapChangeAnnouncement()
		
	//SetGameState( eGameState.Postmatch )
	wait params.npc_map_change_time
	ServerCommand( "map " + params.npc_map_change )
}

function AS_save_player_data()
{
	return
}
/*
function AS_map_changer_params_quick( parameters, map, wait_time = 5, detect_instead = false ) // Unexpected stick to original param
{
	local params = parameters

	params.name = "MapChanger"

	if ( detect_instead )
	{
		params.detected_func = AS_npc_map_changer_detected_func
		params.detected_params = { npc_map_change = map, npc_map_change_time = wait_time }
		
		return params
	}
	params.interacted_func = AS_npc_map_changer_interacted_func
	params.interacted_params = { npc_map_change = map, npc_map_change_time = wait_time, npc_prompt_press = "#MAP_CHANGE_PRESS" + AS_GetNewMapName( map ), npc_prompt_hold = "#MAP_CHANGE_HOLD" + AS_GetNewMapName( map ) }

	return params
}
*/
////////////////////////////////////////////////////////
//=================RESERVE-FUNCTIONS==================//
////////////////////////////////////////////////////////

/*
function AS_LoadoutCrateThink( crate, titan_ammo = false ) // the crates aren't interactable now????
{
	crate.EndSignal( "OnDestroy" )
	while( true )
	{
		local results = crate.WaitSignal( "OnPlayerUse" )
		local player = results.activator

		if ( player.IsPlayer() )
		{
			thread AS_UsingLoadoutCrate( crate, player, titan_ammo )
			wait 1	// debounce on using the crate to minimize the risk of using it twice before the menu opens.
		}
	}
}

function AS_LoadoutCrateRestockAmmoThink( crate, titan_ammo = false )
{
	crate.EndSignal( "OnDestroy" )
	local distSqr
	local crateOrigin = crate.GetOrigin()
	local triggerDistSqr = 96 * 96
	local resetDistSqr = 384 * 384

	while( true )
	{
		wait 1 // check every second
		local playerArray = GetLivingPlayers()
		foreach( player in playerArray )
		{
			if ( player.IsTitan() != titan_ammo )
				continue

			distSqr = DistanceSqr( crateOrigin, player.GetOrigin() )
			if ( distSqr <= triggerDistSqr && player.s.restockAmmoTime < Time() )
			{
				player.s.restockAmmoCrate = crate
				player.s.restockAmmoTime = Time() + 10 // debounce time before you can get new ammo again if you stay next to the crate.
				MessageToPlayer( player, eEventNotifications.CoopAmmoRefilled, null, null )
				EmitSoundOnEntityOnlyToPlayer( player, player, "Coop_AmmoBox_AmmoRefill" )
				RestockPlayerAmmo( player )
			}
			if ( distSqr > resetDistSqr && player.s.restockAmmoTime > 0 && player.s.restockAmmoCrate == crate )
			{
				player.s.restockAmmoCrate = null
				player.s.restockAmmoTime = 0
			}
		}
	}
}

function AS_UsingLoadoutCrate( crate, player, titan_ammo = false )
{
	player.s.usedLoadoutCrate = true
	EmitSoundOnEntityOnlyToPlayer( player, player, "Coop_AmmoBox_Open" )
	if ( titan_ammo )
		Remote.CallFunction_UI( player, "ServerCallback_OpenTitanLoadoutMenu" )
	else
		Remote.CallFunction_UI( player, "ServerCallback_OpenPilotLoadoutMenu" )
}

function AS_DestroyAllLoadoutCrates()
{
	local crateArray = GetScriptManagedEntArray( level.loadoutCrateManagedEntArrayID )
	foreach( crate in crateArray )
		crate.Destroy()
}
Globalize( AS_DestroyAllLoadoutCrates )
*/