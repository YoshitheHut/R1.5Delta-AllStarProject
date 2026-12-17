
npc_basic_humanoid_params <- { name = "NPC_Pilot", npc_model = IMC_MALE_BR, has_weapon = true, for_titans = false, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "CQB_Idle_Casual", npc_weapon = "models/weapons/car101/w_car101.mdl" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
npc_basic_humanoid_minimap_params <- { minimap_show = true, minimap_icon = "ui/menu/all_star_imgs/R1dot5AllStarsSign", minimap_scale = 0.2 }
npc_map_change_ship_params <- { name = "MapChanger", npc_model = DROPSHIP_MODEL, has_weapon = false, for_titans = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5, npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( "mp_nest2" ), npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( "mp_nest2" ) }, detected_func = null, detected_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5 } }

function main()
{
	//FlagSet( "ClassicMP_UsingCustomIntro" )
	SetUp_NPCS_Basic()
}

function SetUp_Interactables()
{
	AS_AddLoadoutCrate( level.nv.attackingTeam, Vector( 178, -393, 288 ), Vector( 0, 0, 0 ), false )
}

function SetUp_NPCS_Basic()
{

	local npc_map_change_ship_nest_params = npc_map_change_ship_params
	local new_map = "mp_nest2"
	//npc_map_change_ship_nest_params.basic_func = AS_npc_static_basic_func
	//npc_map_change_ship_nest_params.basic_params = { npc_anim = "cd_dropship_rescue_side_idle" }
	npc_map_change_ship_nest_params.interacted_params.npc_map_change = new_map
	npc_map_change_ship_nest_params.interacted_params.npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( new_map )
	npc_map_change_ship_nest_params.interacted_params.npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( new_map )
	npc_map_change_ship_nest_params.detected_params.npc_map_change = new_map
	npc_map_change_ship_nest_params.interacted_func = AS_npc_map_changer_interacted_func

	//AS_AddNPCBasic( level.nv.attackingTeam, Vector( -4441, -563, 285 ), Vector( 0, 83, 0 ), npc_map_change_ship_nest_params, npc_basic_humanoid_minimap_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2476, -2103, -16 ), Vector( 0, -93, 0 ), npc_map_change_ship_nest_params, npc_basic_humanoid_minimap_params )
}

//posi( z,x,y )
//rota( x,y,z )
