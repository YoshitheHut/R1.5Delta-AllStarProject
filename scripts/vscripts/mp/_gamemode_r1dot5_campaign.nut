//Controls Main Gamemode Set-up and Run

function main()
{
    printl("R1.5 AllStars Campaign")
	level.nv.attackingTeam = TEAM_IMC
	//local defenders = GetOtherTeam(level.nv.attackingTeam)
	level.loadoutCrateManagedEntArrayID <- CreateScriptManagedEntArray()
	level.entityAllStarEntArray <- CreateScriptManagedEntArray()

	IncludeFile( "mp/r1dot5_npc" )
	IncludeFile( "_gamemode_r1dot5_campaign_shared" )
	IncludeFile( "mp/r1dot5_campaign" )

	AddCallback_OnClientConnecting( COOP_PlayerConnecting )

	FlagSet( "DisableSkits" )

	//SetRoundBased( true )
	//SetEndRoundPlayerState( ENDROUND_FREEZE )  // the state that players will be put into between rounds (aka when resetting)
	//FlagSet( "GameModeAlwaysAllowsClassicIntro" )  // Each round starts with the dropship intro
	//EnableWaveSpawnByDropship( true )

	//Coop_SetNumAllowedRestarts( GetRoundScoreLimit_FromPlaylist() )  // init number of restarts allowed

	//AddClientCommandCallback( "InitSentryTurretPlacement", ClientCallback_InitSentryTurretPlacement )
	//AddClientCommandCallback( "PlaceSentryTurret", ClientCallback_PlaceSentryTurret )
	//AddClientCommandCallback( "AbortSentryTurret", ClientCallback_AbortSentryTurret )

	//AddCallback_OnRodeoStarted( SetCoopPlayerRodeoStarted )
	//AddCallback_OnRodeoEnded( SetCoopPlayerRodeoEnded )

	//level.max_npc_per_side = 12
	//SetGameModeAICount( 0, level.nv.attackingTeam )
	//SetGameModeAICount( level.max_npc_per_side, defenders )
	//SetLevelAICount( 0, level.nv.attackingTeam )
	//SetLevelAICount( level.max_npc_per_side, defenders )

	//level.spectreSpawnStyle = eSpectreSpawnStyle.MAP_PROGRESSION

	//level.spawnRatingFunc_Pilot = Bind( RateSpawnpoint_Coop )
	//level.spawnRatingFunc_Generic = Bind( RateSpawnpoint_Coop )

	//level.AIUseCapturePointTerminals = false // just need to touch in this mode

	//SetGameModeScoreEventOverrideFunc( Coop_SetScoreEventOverride )

}

function EntitiesDidLoad()
{
	if ( IsServer() )
		AS_ServerPreperation()
}

function COOP_PlayerConnecting( player )
{
	// need to set the team earlier or adding bots breaks
	player.SetTeam( level.nv.attackingTeam )
}

function AS_ServerPreperation()
{
	ServerCommand("sv_cheats 1")
	ServerCommand("ent_remove_all trigger_out_of_bounds")
	ServerCommand("sv_cheats 0")
}
