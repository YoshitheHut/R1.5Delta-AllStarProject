//Controls World and NPC Functions

//ServerCommand( "map mp_lobby" )

function main()
{
	Globalize( AS_GetNewMapName )

	//Map specific set-ups ran from _AS ( All Stars ) files.
	local AS_scriptName = "mp/" + GetMapName() + "_AS.nut"
	if ( ScriptExists( AS_scriptName ) )
		IncludeFile( AS_scriptName )

}

function AS_GetNewMapName( map_string )// for use in text pop ups mainly
{
	switch ( map_string )
	{
		case "mp_fracture":
			return "#MP_FRACTURE"
		case "mp_nexus":
			return "#MP_NEXUS"
		case "mp_overlook":
			return "#MP_OVERLOOK"
		case "mp_airbase":
			return "#MP_AIRBASE"
		case "mp_outpost_207":
			return "#MP_OUTPOST_207"
		case "mp_corporate":
			return "#MP_CORPORATE"
		case "mp_boneyard":
			return "#MP_BONEYARD"
		case "mp_angel_city":
			return "#MP_ANGEL_CITY"
		case "mp_lagoon":
			return "#MP_LAGOON"
		case "mp_o2":
			return "#MP_O2"
		case "mp_smugglers_cove":
			return "#MP_SMUGGLERS_COVE"
		case "mp_rise":
			return "#MP_RISE"
		case "mp_relic":
			return "#MP_RELIC"
		case "mp_colony":
			return "#MP_COLONY"
		case "mp_training_ground":
			return "#MP_TRAINING_GROUND"
		case "mp_runoff":
			return "#MP_RUNOFF"
		case "mp_swampland":
			return "#MP_SWAMPLAND"
		case "mp_wargames":
			return "#MP_WARGAMES"
		case "mp_harmony_mines":
			return "#MP_HARMONY_MINES"
		case "mp_haven":
			return "#MP_HAVEN"
		case "mp_switchback":
			return "#MP_SWITCHBACK"
		case "mp_backwater":
			return "#MP_BACKWATER"
		case "mp_sandtrap":
			return "#MP_SANDTRAP"
		case "mp_zone_18":
			return "#MP_ZONE18"
		case "mp_box":
			return "#MP_BOX"
		case "mp_nest2":
			return "#MP_NEST2"
		case "mp_mia":
			return "#MP_MIA"
		case "mp_npe":
			return "#MP_NPE"
		// Titanfall 2 maps, do I bother?
		case "mp_black_water_canal":
			return "#MP_BLACK_WATER_CANAL"
		case "mp_coliseum":
			return "#MP_COLISEUM"
		case "mp_coliseum_column":
			return "#MP_COLISEUM_COLUMN"
		case "mp_colony02": // do i bother with R2 maps... maybe not the dupes - Y
			return "#MP_COLONY02"
		case "mp_complex3":
			return "#MP_COMPLEX3"
		case "mp_crashsite3":
			return "#MP_CRASHSITE3"
		case "mp_drydock":
			return "#MP_DRYDOCK"
		case "mp_eden":
			return "#MP_EDEN"
		case "mp_forwardbase_kodai":
			return "#MP_FORWARDBASE_KODAI"
		case "mp_glitch":
			return "#MP_GLITCH"
		case "mp_grave":
			return "#MP_GRAVE"
		case "mp_homestead":
			return "#MP_HOMESTEAD"
		case "mp_lf_deck":
			return "#MP_LF_DECK"
		case "mp_lf_meadow":
			return "#MP_LF_MEADOW"
		case "mp_lf_stacks":
			return "#MP_LF_STACKS"
		case "mp_lf_township":
			return "#MP_LF_TOWNSHIP"
		case "mp_lf_traffic":
			return "#MP_LF_TRAFFIC"
		case "mp_lf_uma":
			return "#MP_LF_UMA"
		case "mp_relic02": // dupe, worse one at that
			return "#MP_RELIC02"
		case "mp_thaw":
			return "#MP_THAW"
	}
	return "No_Idea"
}