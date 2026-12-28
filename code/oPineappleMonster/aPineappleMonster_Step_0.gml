/// IMPORT

AI = global.AILevels[ID];

if (AI == 0)
{
    exit;
}

if (CurrentPhase == "Reset")
{
    CurrentPhase = "NotSpawned";
    SpawnDelay = BaseSpawnDelay;
    Cam = -1;
    WaveNum = 0;
    ChompersSpawnedInWave = 0;
    WaveSpawnTimer = 0;
}

if (CurrentPhase == "NotSpawned")
{
    if (SpawnDelay <= 0)
    {
        CurrentPhase = "InCams";
        CamNum = (CamNum + 1) % array_length(CamOrder);
        Cam = CamOrder[CamNum];
        fuzz_up(Cam);
        set_wave_quota();
        set_wave_spawn_timer();
    }
    else
    {
        SpawnDelay -= 0.016666666666666666;
    }
}

if (CurrentPhase == "InCams")
{
    var Watched = global.CamUp && global.MonitorSystem == "Cameras" && global.Cam == Cam;
    
    if (Watched && global.Flashlight)
    {
        CurrentPhase = "Flashed";
        FlashedTime = global.RunTime;
        FlashedFrames = 0;
        ShakeValue = 70;
        kill_all_chompers();
        audio_play_sound(SOUND_Flashed, 20, false);
    }
    
    if (MinionSpawnPhase == "SpawningWave")
    {
        if (WaveSpawnDelay <= 0)
        {
            spawn_chomper();
            ChompersSpawnedInWave++;
            WaveSpawnDelay = BaseWaveSpawnDelay;
            
            if (ChompersSpawnedInWave >= ChomperWaveQuota)
            {
                set_wave_spawn_timer();
                MinionSpawnPhase = "NotSpawning";
                ChompersSpawnedInWave = 0;
                WaveNum++;
            }
        }
        else
        {
            WaveSpawnDelay -= 0.016666666666666666;
        }
    }
    else
    {
        WaveSpawnTimer -= 0.016666666666666666;
        
        if (WaveSpawnTimer <= 0)
        {
            MinionSpawnPhase = "SpawningWave";
            set_wave_quota();
            WaveNum++;
        }
    }
}

if (CurrentPhase == "Flashed")
{
    if (FlashedFrames >= 30)
    {
        fuzz_up(Cam);
        CurrentPhase = "Reset";
    }
    else
    {
        FlashedFrames++;
        ShakeValue = max(ShakeValue - 4, 0);
    }
}

depth = 4;


