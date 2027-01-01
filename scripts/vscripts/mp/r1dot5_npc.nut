//Controls Main NPC Setup
const DEF_WAIT_TIME = 2.5
COL_BOX_SIZE_SMALL_POS <- Vector( 5, 5, 10 )
COL_BOX_SIZE_SMALL_NEG <- Vector( -5, -5, 0 )
::SHOW_ON_MINIMAP_PARAMS <- { minimap_show = true, minimap_icon = "ui/menu/all_star_imgs/R1dot5AllStarsSign", minimap_scale = 0.2 }



basic_npc_minimap_params_default <- { minimap_show = false, minimap_icon = "vgui/hud/coop/coop_ammo_locker_icon", minimap_scale = MINIMAP_LOADOUT_CRATE_SCALE }
NPC_GUNARRAY_HUMAN <- [ "rspn101/w_rspn101", "car101/w_car101", "lmg_hemlok/w_lmg_hemlok", "at_rifle/w_at_rifle" ]
NPC_GUNARRAY_TITAN <- [ "xotbr16/w_xotbr16", "titan_rocket_launcher/titan_rocket_launcher", "thr_40mm/w_thr_40mm", "titan_sniper_rifle/w_titan_sniper_rifle" ]
//models/weapons/ is pre-included to be easier on dev

function main()
{
	///////////////////////////Params
	Globalize( AS_NPC_PropParams )
	Globalize( AS_NPC_HumanoidParams )
	Globalize( AS_NPC_AddMapchangerParams )
	///////////////////////////Add NPC
	Globalize( AS_AddNPCBasic )
	Globalize( AS_AddNPCHumanoid )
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

function AS_AddNPCBasic( team, origin, angles, required_params, minimap_params = basic_npc_minimap_params_default )
{
	local npcCount = GetScriptManagedEntArray( level.entityAllStarEntArray ).len()
	local npc = CreatePropDynamic( required_params.npc_model, origin, angles, 6 )
	npc.SetTeam( team )

	//moved weapons to add humanoid

	AddToScriptManagedEntArray( level.entityAllStarEntArray, npc )

	AS_SharedNPCSetUp( npc, npcCount, required_params, minimap_params )
}

function AS_AddNPCHumanoid( team, origin, angles, required_params, minimap_params = basic_npc_minimap_params_default )
{
	local npcCount = GetScriptManagedEntArray( level.entityAllStarEntArray ).len()

	local npc = CreateEntity( required_params.type )
	npc.kv.model = required_params.npc_model
	npc.kv.fadedist = -1
	npc.kv.solid = 0 // 0 = no collision, 2 = bounding box, 6 = use vPhysics, 8 = hitboxes only
	npc.kv.MinAnimTime = 5
	npc.kv.MaxAnimTime = 10
	npc.SetOrigin( origin )
	npc.SetAngles( angles )

	DispatchSpawn( npc )

	npc.SetOrigin( origin )
	npc.SetAngles( angles )
	npc.SetTeam( team )

	npc.s.collision_box <- AS_NPC_CollisionCreate( npc )

	if ( required_params.is_titan )
		AS_AddNPCTitanHatch( npc, origin, angles, required_params.npc_model )

	if ( required_params.npc_weapon != ( "" || null ) )
		AS_AddNPCGunBasic( npc, origin, angles, required_params.npc_weapon )

	AddToScriptManagedEntArray( level.entityAllStarEntArray, npc )

	AS_SharedNPCSetUp( npc, npcCount, required_params, minimap_params )
}

function AS_NPC_CollisionCreate( npc, min = COL_BOX_SIZE_SMALL_NEG, max = COL_BOX_SIZE_SMALL_POS )
{
	local npc_box = CreateEntity( "prop_dynamic" )
	npc_box.kv.solid = 6
	npc_box.kv.spawnflags = 1
	npc_box.kv.model = "models/dev/empty_model.mdl"
	DispatchSpawn( npc_box )
	npc_box.SetSize( min, max )
	npc_box.SetParent( npc )
	npc_box.SetOrigin( npc.GetOrigin() )
	npc_box.SetAngles( npc.GetAngles() )
	return npc_box
}

function AS_NPC_HumanoidParams( model = IMC_MALE_BR, weapon_ref = "random", actually_titan = false) // create humanoid parameters
{
	local humanoid_table = { type = "prop_dynamic", npc_model = model, npc_weapon = weapon_ref, for_titans = false, is_titan = actually_titan, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "CQB_Idle_Casual" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
	//npc_soldier
	if ( actually_titan )
	{
		//humanoid_table.type = "npc_titan"
		if ( weapon_ref == "random" )
			humanoid_table.npc_weapon = "random_titan"
		humanoid_table.basic_params.npc_anim = "at_IDLE_2"
	}
	return humanoid_table
}

function AS_NPC_PropParams( model )
{
	return { type = "prop_dynamic", npc_model = model, npc_weapon = "", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
}

function AS_NPC_AddMapchangerParams( required_params, map_name, wait_time = DEF_WAIT_TIME, detected_instead = false ) // attaches map changer parameters
{
	if ( detected_instead )
	{
		required_params.detected_func = AS_npc_map_changer_detected_func
		required_params.detected_params = { npc_map_change = map_name, npc_map_change_time = wait_time }
		return required_params
	}
	required_params.interacted_func = AS_npc_map_changer_interacted_func
	required_params.interacted_params = { npc_map_change = map_name, npc_map_change_time = wait_time, npc_prompt_press = "#MAP_CHANGE_PRESS" + AS_GetNewMapName( map_name ), npc_prompt_hold = "#MAP_CHANGE_HOLD" + AS_GetNewMapName( map_name ) }
	return required_params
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
	if ( !( npc_model in level.hatchModels ) )
		return

	local hatch_model = level.hatchModels[ npc_model ]
	
	npc.s.hatch <- CreatePropDynamic( hatch_model, null, null, 0 )
	npc.s.hatch.SetParent( npc, "HATCH_PANEL" )
	npc.s.hatch.Anim_Play( "hatch_rodeo_panel_close_idle" )
}

function AS_NPCRandomWeapon( specified_weapons = NPC_GUNARRAY_HUMAN )
{
	return "models/weapons/" + Random( specified_weapons ) + ".mdl"
}

function AS_SharedNPCSetUp( npc, npcCount, required_params, minimap_params )
{
	if ( required_params.basic_func != null )
	{
		thread required_params.basic_func( npc, required_params.basic_params )
	}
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
		required_params.interacted_params.for_titans <- required_params.for_titans
		if ( npc.s.collision_box != null )
		{
			npc.s.collision_box.SetUsable()
			if ( required_params.for_titans )
				npc.s.collision_box.SetUsableByGroup( "titan" )
			else
				npc.s.collision_box.SetUsableByGroup( "pilot" )
			npc.s.collision_box.SetUsePrompts( required_params.interacted_params.npc_prompt_hold, required_params.interacted_params.npc_prompt_press )
			thread required_params.interacted_func( npc.s.collision_box, required_params.interacted_params )
		}
		else
		{
			npc.SetUsable()
			if ( required_params.for_titans )
				npc.SetUsableByGroup( "titan" )
			else
				npc.SetUsableByGroup( "pilot" )
			npc.SetUsePrompts( required_params.interacted_params.npc_prompt_hold, required_params.interacted_params.npc_prompt_press )
			thread required_params.interacted_func( npc, required_params.interacted_params )
		}
	}
	if ( required_params.detected_func != null )
	{
		required_params.detected_params.for_titans <- required_params.for_titans
		if ( npc.s.collision_box != null )
			thread required_params.detected_func( npc.s.collision_box, required_params.detected_params )
		else
			thread required_params.detected_func( npc, required_params.detected_params )
	}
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