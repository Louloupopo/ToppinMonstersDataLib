/// IMPORT

BaseStepInterval = 75;
KillTimeMin = 80;
KillTimeMax = 120;
StepTimer = 0;
StepsDone = 0;
BaseTotalSteps = 5;
DoorClosedFrames = 0;
DoorOpenFrames = 0;
KnockDoorTime = 120;
EnterProgress = 0;
KnifeProgress = 0;
SpawnTimer = 1;
ArmOffsetX = 67;
ArmOffsetY = -34;
BodyOffsetX = 1856;
BodyOffsetY = 720;
HeadOffsetY = 0;
PowerDrain = 1;
StingerSound = undefined;
HeadXVel = 0;
HeadYVel = 0;
HeadChoppedAngularVel = 0;
ScaleFactor = 0.75;
SpriteIndex = 1;
DoorHasBeenOpenSinceAttackStart = false;
WalkBobbingAmplitude = 15;
ArmRaiseFactor = 0;
HeadTurnAngularVel = 0;
HeadAngleOffset = 0;
BodyTurnAngularVel = 0;
BodyAngleOffset = 0;
ArmTurnAngularVel = 0;
ArmAngleOffset = 0;
BodySlideInSpeed = 0;
BodySlideInOffset = 0;
HeadPeekGrowFactor = 0;
Side = -1;
Phase = "Reset";
Frame = 0;

// Spawn bodyparts
Head = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
HeadChopped = instance_create_layer(-300, -300, "InFrontOf_Wall", oOfficeSprite);
Body = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
Arm = instance_create_layer(-300, -300, "Behind_Wall", oOfficeSprite);
// Sprites & Audio

// Change to use blend color like Big Top instead of sprite indexes for darkness
SPRITE_Head = skin_sprite(#s("SausageMonster_Head"), ID, get_sprite_filenames(1, 3)); // Temp
SPRITE_HeadChopped = skin_sprite(#s("SausageMonster_HeadChopped"), ID, "sprite_04.png");
SPRITE_Body = skin_sprite(#s("SausageMonster_Body"), ID, get_sprite_filenames(5, 6)); // Temp
SPRITE_Arm = skin_sprite(#s("SausageMonster_Arm_Raised"), ID, get_sprite_filenames(7, 8)); // Temp

SOUND_Step1 = skin_sound(#sfx("HeavyStep1"), ID, "sq_step1");
SOUND_Step2 = skin_sound(#sfx("HeavyStep2"), ID, "sq_step2");

SOUND_Stinger = skin_sound(#sfx("CreepyStinger"), ID, "sq_stinger");
SOUND_Knife = skin_sound(#sfx("PullOutKnife"), ID, "sq_knife");
SOUND_Scare = skin_sound(sfxWindowScare, ID, "sq_scare");

SOUND_HeadChoppedVoice = skin_sound_generate_array([#voc("SausageChopped1"), #voc("SausageChopped2")], ID, "voc_headChoppedVoice");
SOUND_HeadChoppedGore = skin_sound(#sfx("HeadChoppedGore"), ID, "sq_headChoppedGore");

// Remember to delete sprites in cleanup

with (Head)
{
    DrawDepth = -1;
    sprite_index = other.SPRITE_Head;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (HeadChopped)
{
    DrawDepth = -1;
    sprite_index = other.SPRITE_HeadChopped;
    image_xscale = 1;
    image_yscale = 1;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (Body)
{
    DrawDepth = -3;
    sprite_index = other.SPRITE_Body;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
}

with (Arm)
{
    DrawDepth = -4;
    sprite_index = other.SPRITE_Arm;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = 0;
    image_alpha = 0;
    image_speed = 0;
    image_angle = 180;
}

pick_side = function()
{
    var PickedSide = (irandom(1) == 0) ? -1 : 1;
    
    if (!doorway_available(PickedSide))
    {
        PickedSide = -PickedSide;
        
        if (!doorway_available(PickedSide))
        {
            PickedSide = 0;
        }
    }
    
    return PickedSide;
};

skip_spawn_timer = function()
{
    SpawnTimer = 0;
};

exit;

dbg_view("SausageDebug", true);
DebugSection = dbg_section("Sausage");
dbg_watch(ref_create(self, "Phase"), "Phase");
dbg_watch(ref_create(self, "SpawnTimer"), "SpawnTimer");
dbg_watch(ref_create(self, "Frame"), "Frame");
dbg_slider(ref_create(self, "EnterProgress"), 0, 1);
dbg_watch(ref_create(self, "StepsDone"), "StepsDone");
dbg_watch(ref_create(self, "DoorHasBeenOpenSinceAttackStart"), "DoorHasBeenOpenSinceAttackStart");
dbg_button("Spawn", ref_create(self, "skip_spawn_timer"));
dbg_slider(ref_create(self, "ArmOffsetX"), -50, 50);
dbg_slider(ref_create(self, "ArmOffsetY"), -50, 50);
