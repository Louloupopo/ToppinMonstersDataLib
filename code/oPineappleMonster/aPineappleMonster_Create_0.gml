/// IMPORT

CurrentPhase = "NotSpawned";
MinionSpawnPhase = "SpawningWave";
BaseSpawnDelay = 10;
SpawnDelay = BaseSpawnDelay;
WaveSpawnTimer = 0;
BaseWaveSpawnDelay = 0.1;
WaveSpawnDelay = BaseWaveSpawnDelay;
ChompersSpawnedInWave = 0;
ChomperWaveQuota = 0;
WaveNum = 0;
CamOrder = array_shuffle([1, 2, 3, 4, 5, 6, 7, 8]);
CamNum = 0;
Cam = -1;
FlashedFrames = 0;
ShakeValue = 0;
FlashedTime = -1;

SPRITE_CamerasIdle = skin_sprite(#s("PineappleCamIdle"), ID, "sprite_01.png");
SPRITE_CamerasFlashedBody = skin_sprite(#s("PineappleCamFlashed_body"), ID, "sprite_02.png");
SPRITE_CamerasFlashedHand = skin_sprite(#s("PineappleCamFlashed_hand"), ID, "sprite_03.png");
SPRITE_CamerasFlashedHead = skin_sprite(#s("PineappleCamFlashed_head"), ID, "sprite_04.png");
SPRITE_Chomper = skin_sprite(#s("PineappleChomper"), ID, get_sprite_filenames(5, 8));
SPRITE_CamRadar = skin_sprite(#s("CamRadarIcon_Pineapple"), ID, "camradar.png");
SOUND_Flashed = skin_sound(#sfx("PineappleFlashed"), ID, "sq_flashed");
SOUND_ChomperHit = skin_sound(#sfx("ChomperHit"), ID, "sq_chomperHit");

// Make sure everything is deleted in CleanUp

spawn_chomper = function()
{
    var SideToSpawn;
    
    if (global.MouseX < 240)
    {
        SideToSpawn = 1;
    }
    else if (global.MouseX > 400)
    {
        SideToSpawn = -1;
    }
    else
    {
        SideToSpawn = (irandom(1) == 0) ? -1 : 1;
    }
    
    var NewChomper = 
    {
        Owner: other,
        Side: SideToSpawn
    };

    instance_create_depth(0, 0, 0, oPIZZATOWERPineappleChomper, NewChomper);
};

set_wave_quota = function()
{
    ChomperWaveQuota = floor(2 + (WaveNum * 0.75));
};

set_wave_spawn_timer = function()
{
    WaveSpawnTimer = lerp(15, 8.5, AI / 20);
};

kill_all_chompers = function()
{
    with (oPIZZATOWERPineappleChomper)
    {
        kill();
    }
};

exit;

dbg_view("PineappleDebug", true);
DebugSection = dbg_section("Behavior");
dbg_watch(ref_create(self, "CurrentPhase"), "Phase");
dbg_watch(ref_create(self, "SpawnDelay"), "Spawn Delay");
dbg_watch(ref_create(self, "MinionSpawnPhase"), "Minion Spawn Phase");
dbg_watch(ref_create(self, "WaveSpawnTimer"), "Chomper Spawn Timer");
dbg_watch(ref_create(self, "ChompersSpawnedInWave"), "Wave Spawned");
dbg_watch(ref_create(self, "ChomperWaveQuota"), "Wave Quota");
dbg_button("Spawn Chomper", ref_create(self, "spawn_chomper"));
dbg_button("Kill All Chompers", ref_create(self, "kill_all_chompers"));