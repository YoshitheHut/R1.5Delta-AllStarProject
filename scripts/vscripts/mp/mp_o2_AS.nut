function main()
{
	//FlagSet( "ClassicMP_UsingCustomIntro" )
	SetUp_NPCS_Basic()
	//onlyimc()
}

function SetUp_NPCS_Basic()
{
	local map_changer_human_params = AS_NPC_HumanoidParams( IMC_MALE_BR )
	AS_NPC_AddMapchangerParams( map_changer_human_params, "mp_nest2" )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 2506, -2103, -16 ), Vector( 0, -93, 0 ), map_changer_human_params, SHOW_ON_MINIMAP_PARAMS )
	map_changer_human_params.npc_model = IMC_MALE_DM
	AS_NPC_AddMapchangerParams( map_changer_human_params, "mp_relic" )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 2700, -2179, -13 ), Vector( 0, 158, 0 ), map_changer_human_params, SHOW_ON_MINIMAP_PARAMS )

	local npc_dropship_params = AS_NPC_PropParams( DROPSHIP_MODEL )
	//npc_dropship_params.basic_func = AS_npc_static_basic_func
	//npc_dropship_params.basic_func = { npc_anim = "cd_dropship_rescue_side_idle" }
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 2476, -2003, -16 ), Vector( 0, 0, 0 ),  npc_dropship_params )

	local pilot_human_params = AS_NPC_HumanoidParams( IMC_MALE_CQ )

	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( -801, 2369, 334 ), Vector( 0, 158, 0 ), pilot_human_params )
	//AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( -801, 2369, 334 ), Vector( 0, -51, 0 ), pilot_human_params )
	pilot_human_params.npc_model = TEAM_IMC_GRUNT_MDL
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( -478, -459, 451 ), Vector( 0, 0, 0 ), pilot_human_params )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( -548, -459, 451 ), Vector( 0, 180, 0 ), pilot_human_params )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 365, 353, 124 ), Vector( 0, 0, 0 ), pilot_human_params )
	pilot_human_params.npc_model = AS_HOLO_PILOT
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 2350, -2229, -13 ), Vector( 0, 0, 0 ), pilot_human_params )

	local titan_params = AS_NPC_HumanoidParams( ATLAS_MODEL, "random_titan", true )

	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 2730, -2329, -13 ), Vector( 0, 225, 0 ), titan_params )
	titan_params.npc_model = OGRE_MODEL
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 2164, -4008, -150 ), Vector( 0, -77, 0 ), titan_params )
	titan_params.basic_params.npc_anim = "idle_scan"
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( -2643, 843, -24 ), Vector( 0, 60, 0 ), titan_params )

}

function SetUp_NPCS_Moving()
{
}

//posi( z,x,y )
//rota( x,y,z )
//It seems doing getposs is more forward than should be, adapt Vector accordingly
