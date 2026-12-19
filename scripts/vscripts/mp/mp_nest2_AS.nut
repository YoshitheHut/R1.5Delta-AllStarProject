
npc_basic_humanoid_params <- { name = "AS_SpectreTheGrafted", npc_model = IMC_SPECTRE_MODEL, npc_weapon = "random", for_titans = false, is_titan = false, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "sp_casual_idle", npc_weapon = "models/weapons/rspn101/w_rspn101.mdl" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
npc_basic_humanoid_minimap_params <- { minimap_show = true, minimap_icon = "ui/menu/all_star_imgs/R1dot5AllStarsSign", minimap_scale = 0.2 }
npc_map_change_ship_params <- { name = "AS_MapChanger", npc_model = DROPSHIP_MODEL, npc_weapon = "", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5, npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( "mp_nest2" ), npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( "mp_nest2" ) }, detected_func = null, detected_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5 } }

function main()
{
	SetUp_NPCS_Basic()
}

function SetUp_Interactables()
{
	AS_AddLoadoutCrate( level.nv.attackingTeam, Vector( 178, -393, 288 ), Vector( 0, 0, 0 ), false )
}

function SetUp_NPCS_Basic()
{
	local npc_map_change_ship_relic_params = npc_map_change_ship_params
	local new_map = "mp_relic"
	npc_map_change_ship_relic_params.interacted_params.npc_map_change = new_map
	npc_map_change_ship_relic_params.interacted_params.npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( new_map )
	npc_map_change_ship_relic_params.interacted_params.npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( new_map )
	npc_map_change_ship_relic_params.detected_params.npc_map_change = new_map
	npc_map_change_ship_relic_params.interacted_func = AS_npc_map_changer_interacted_func

	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 3415, -3469, 8 ), Vector( 0, -90, 0 ), npc_map_change_ship_relic_params, npc_basic_humanoid_minimap_params )

	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 178, -390, 288 ), Vector( 0, 0, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 178, -415, 288 ), Vector( 0, 45, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 178, -365, 288 ), Vector( 0, -45, 0 ), npc_basic_humanoid_params )

	local npc_basic_pilot_params = npc_basic_humanoid_params
	npc_basic_pilot_params.npc_model = IMC_MALE_BR
	npc_basic_pilot_params.npc_weapon = "models/weapons/car101/w_car101.mdl"
	npc_basic_pilot_params.basic_params.npc_anim = "CQB_Idle_Casual"

	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 178, -500, 288 ), Vector( 0, 180, 0 ), npc_basic_pilot_params )
}

//posi( z,x,y )
//rota( x,y,z )