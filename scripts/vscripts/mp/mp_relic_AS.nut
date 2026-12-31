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

	local npc_dropship_params = AS_NPC_PropParams( DROPSHIP_MODEL )
	AS_NPC_AddMapchangerParams( npc_dropship_params, "mp_o2" )
	npc_dropship_params.basic_func = AS_npc_static_basic_func
	npc_dropship_params.basic_func = { npc_anim = "cd_dropship_rescue_side_idle" }
	AS_AddNPCBasic( level.nv.attackingTeam, Vector( 5720, -2800, 80 ), Vector( 0, 83, 0 ), npc_dropship_params, SHOW_ON_MINIMAP_PARAMS )
}

//posi( z,x,y )
//rota( x,y,z )
