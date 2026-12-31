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
	local npc_map_change_ship_relic_params = AS_NPC_PropParams( DROPSHIP_MODEL )
	AS_NPC_AddMapchangerParams( npc_map_change_ship_relic_params, "mp_o2" )
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 3415, -3469, 8 ), Vector( 0, -90, 0 ), npc_map_change_ship_relic_params, SHOW_ON_MINIMAP_PARAMS )

	local spectre_humanoid_params = AS_NPC_HumanoidParams( IMC_SPECTRE_MODEL )//sp_casual_idle
	spectre_humanoid_params.basic_params.npc_anim = "sp_casual_idle"
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 178, -390, 288 ), Vector( 0, 0, 0 ), spectre_humanoid_params )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 178, -415, 288 ), Vector( 0, 45, 0 ), spectre_humanoid_params )
	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 178, -365, 288 ), Vector( 0, -45, 0 ), spectre_humanoid_params )

	local npc_basic_pilot_params = AS_NPC_HumanoidParams( IMC_MALE_DM )
	npc_basic_pilot_params.npc_weapon = "models/weapons/car101/w_car101.mdl"

	AS_AddNPCHumanoid( level.nv.attackingTeam, Vector( 178, -500, 288 ), Vector( 0, 180, 0 ), npc_basic_pilot_params )
}

//posi( z,x,y )
//rota( x,y,z )