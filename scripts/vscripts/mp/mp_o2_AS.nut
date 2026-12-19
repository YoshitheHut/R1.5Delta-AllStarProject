
npc_basic_humanoid_params <- { name = "AS_NPC_Pilot", npc_model = IMC_MALE_BR, npc_weapon = "random", for_titans = false, is_titan = false, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "CQB_Idle_Casual" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
npc_basic_humanoid_minimap_params <- { minimap_show = true, minimap_icon = "ui/menu/all_star_imgs/R1dot5AllStarsSign", minimap_scale = 0.2 }
npc_basic_ship_params <- { name = "AS_NPC_DropShip", npc_model = DROPSHIP_MODEL, npc_weapon = "", for_titans = false, is_titan = false, basic_func = null, basic_params = {}, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }
npc_map_change_humanoid_params <- { name = "AS_MapChanger_Pilot", npc_model = IMC_MALE_BR, npc_weapon = "random", for_titans = false, is_titan = false, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "CQB_Idle_Casual" }, interacted_func = null, interacted_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5, npc_prompt_press = MAP_CHANGE_PROMPT_PRESS + AS_GetNewMapName( "mp_nest2" ), npc_prompt_hold = MAP_CHANGE_PROMPT_HOLD + AS_GetNewMapName( "mp_nest2" ) }, detected_func = null, detected_params = { npc_map_change = "mp_nest2", npc_map_change_time = 5 } }
npc_basic_titan_params <- { name = "AS_Auto_Titan", npc_model = ATLAS_MODEL, npc_weapon = "random_titan", for_titans = true, is_titan = true, basic_func = AS_npc_static_basic_func, basic_params = { npc_anim = "at_IDLE_2" }, interacted_func = null, interacted_params = {}, detected_func = null, detected_params = {} }

function main()
{
	//FlagSet( "ClassicMP_UsingCustomIntro" )
	SetUp_NPCS_Basic()
	//onlyimc()
}

function SetUp_NPCS_Basic()
{
	AS_AddNPC_MapChanger( level.nv.attackingTeam, Vector( 2476, -2003, -16 ), Vector( 0, 0, 0 ), "mp_relic", npc_basic_ship_params, 5, false, npc_basic_humanoid_minimap_params )
	
	npc_basic_humanoid_params.npc_model = IMC_MALE_BR
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2506, -2103, -16 ), Vector( 0, -93, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( -801, 2369, 334 ), Vector( 0, -51, 0 ), npc_basic_humanoid_params )
	npc_basic_humanoid_params.npc_model = TEAM_IMC_GRUNT_MDL
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2650, -2229, -13 ), Vector( 0, 158, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( -478, -459, 451 ), Vector( 0, 0, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( -548, -459, 451 ), Vector( 0, 180, 0 ), npc_basic_humanoid_params )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 365, 353, 124 ), Vector( 0, 0, 0 ), npc_basic_humanoid_params )
	npc_basic_humanoid_params.npc_model = AS_HOLO_PILOT
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2350, -2229, -13 ), Vector( 0, 0, 0 ), npc_basic_humanoid_params )

	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2730, -2329, -13 ), Vector( 0, 225, 0 ), npc_basic_titan_params )
	npc_basic_titan_params.npc_model = OGRE_MODEL
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2164, -4008, -150 ), Vector( 0, -77, 0 ), npc_basic_titan_params )
	npc_basic_titan_params.basic_params.npc_anim = "idle_scan"
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( -2643, 843, -24 ), Vector( 0, 60, 0 ), npc_basic_titan_params )

}

function SetUp_NPCS_Moving()
{
}

//posi( z,x,y )
//rota( x,y,z )
//It seems doing getposs is more forward than should be, adapt Vector accordingly
