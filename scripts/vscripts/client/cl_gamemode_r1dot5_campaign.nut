function main()
{
	if ( IsLobby() )
		return

	Globalize( AS_MapChangeAnnouncement )
}

/*
function CoopTD_Client_GameStateChangedCallback()
{
	local player  = GetLocalClientPlayer()
	local gameState = GetGameState()

	if ( gameState == eGameState.WinnerDetermined )
	{
		player.Signal( "SentryTurretPlacementNag_Stop" )
		if ( Coop_IsGameOver() )
		{
			//HACK - Need to update COOP to use GameStateEpilogue/Postmatch in a proper fashion.
			HideScoreboard()
			SetCrosshairPriorityState( crosshairPriorityLevel.MENU, CROSSHAIR_STATE_HIDE_ALL )
		}
	}
	else if ( gameState == eGameState.Prematch )
	{
		level.enemyAnnounceInProgress 		= false
		level.enemyAnnounce_queueProcessing = false
		level.enemyAnnounce_pageWaiting 	= false
		level.enemyAnnounceQueue 			= []
		level.enemyAnnounceDisplayList 		= []
	}
}

function Coop_CloakSettings()
{
	SetCloakPilotSettings( 0.012, 0.02, 0.95, 0.25 )	// 0.012, 0.02, 1.2, 0.25
	SetCloakTitanSettings( 0.003, 0.01, 1.0, 0.25 )		// 0.00015, 0.0, 1.0, 0.05
}

// script_client ServerCallback_TD_WaveAnnounce( 0, 0 )
function ServerCallback_TD_WaveAnnounce( waveIdx, waveNameID, isCheckpointRestart, restartsRemaining )
{
	Client_WaveAnnounceSplash( waveIdx, waveNameID, isCheckpointRestart, restartsRemaining )
}
Globalize( ServerCallback_TD_WaveAnnounce )


function Client_WaveAnnounceSplash( waveIdx, waveNameID, isCheckpointRestart, restartsRemaining )
{
	local isFinalWave = ( level.nv.TDCurrWave == level.nv.TDNumWaves )

	local titleStr = "#WAVE_INCOMING"
	if ( isFinalWave )
	{
		if ( isCheckpointRestart )
			titleStr = "#WAVE_RESTARTING_FINAL"
		else
			titleStr = "#WAVE_INCOMING_FINAL"
	}
	else if ( isCheckpointRestart )
	{
		titleStr = "#WAVE_RESTARTING"
	}

	local announcement = CAnnouncement( titleStr )
	announcement.SetOptionalTextArgsArray( [ waveIdx + 1 ] )
	announcement.SetSoundAlias( "UI_InGame_CoOp_WaveIncoming" )
	announcement.SetPurge( true )
	announcement.SetDuration( 4.5 )

	local waveNameStr = GetWaveNameStrByID( waveNameID )

	if ( waveNameStr != null )
	{
		announcement.SetSubText( "#WAVE_NAME" )
		announcement.SetOptionalSubTextArgsArray( [ waveNameStr ] )
	}

	if ( isCheckpointRestart )
	{
		local alias = "#WAVE_RETRIES_REMAINING"
		if ( restartsRemaining == 1 )
			alias = "#WAVE_RETRIES_REMAINING_ONE"
		else if ( restartsRemaining == 0 )
			alias = "#WAVE_RETRIES_REMAINING_NONE"

		announcement.SetSubText2( alias, restartsRemaining )
	}

	AnnouncementFromClass( GetLocalClientPlayer(), announcement )
}
*/

function AS_MapChangeAnnouncement()
{
	local announcement = CAnnouncement( "#CHANGING_MAP_ACTIVATED" )
	//announcement.SetOptionalTextArgsArray( [ level.nv.TDCurrWave, level.nv.TDNumWaves ] )
	announcement.SetSubText( "#CHANGING_MAP_ACTIVATED_HINT" )
	//announcement.SetSoundAlias( "UI_InGame_CoOp_WaveSurvived" )
	announcement.SetPurge( true )
	announcement.SetDuration( 4.5 )

	AnnouncementFromClass( GetLocalClientPlayer(), announcement )
}
