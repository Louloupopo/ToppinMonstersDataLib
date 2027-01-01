/// IMPORT

AI = global.AILevels[ID];

if (Phase == "Reset")
{
    StepsDone = 0;
    EnterProgress = 0;
    ArmRaiseFactor = 0;
    SpriteIndex = 1;
    Frame = 0;
    DoorClosedFrames = 0;
    DoorOpenFrames = 0;
    ScaleFactor = 0.6;
    Head.image_alpha = 0;
    HeadChopped.image_alpha = 0;
    Phase = "Inactive";
    
    if (AI < 21)
    {
        SpawnTimer = round((820 / (AI + 10)) * random_range(0.75, 1.25));
    }
    else
    {
        SpawnTimer = round((480 / (AI + 10)) * random_range(0.75, 1.25));
    }
}

if (Phase == "Inactive")
{
    if (SpawnTimer <= 0)
    {
        Side = pick_side();
        
        if (Side != 0)
        {
            StepsDone = 0;
            Phase = "Walking";
            occupy_doorway(ID, Side);
        }
    }
    
    if (AI > 0)
    {
        SpawnTimer -= 0.016666666666666666;
    }
}

var StepInterval = BaseStepInterval - lerp(0, 35, AI / 20);
var TotalSteps = BaseTotalSteps;

if (AI >= 21)
{
    StepInterval = 20;
    TotalSteps = ceil(BaseTotalSteps * 1.25);
}

if (Phase == "Walking")
{
    if (Frame >= StepInterval)
    {
        if (StepsDone == 0)
        {
            StingerSound = simple_sound(SOUND_Stinger, 1200 * Side, 0, false, 0.25);
        }
        
        if (StepsDone >= (TotalSteps - 1))
        {
            Phase = "Peeking In";
        }
        
        var StepClip = ((StepsDone % 2) == 0) ? SOUND_Step1 : SOUND_Step2;
        var StepSound = reverb_sound(StepClip, 1500 * Side, 0);
        audio_sound_gain(StepSound, lerp(0, 1, (StepsDone + 1) / TotalSteps), 0);
        StepsDone++;
        Frame = 0;
    }
}

if (Phase == "Peeking In")
{
    EnterProgress = Frame / StepInterval;
    
    if (Frame >= (StepInterval * 0.5))
    {
        SpriteIndex = 0;
    }
    
    if (Frame >= StepInterval)
    {
        if (StingerSound != undefined && audio_is_playing(StingerSound))
        {
            audio_stop_sound(StingerSound);
        }
        
        EnterProgress = 1;
        Frame = 0;
        var StepClip = ((StepsDone % 2) == 0) ? SOUND_Step1 : SOUND_Step2;
        reverb_sound(StepClip, 1250 * Side, 0, false, 2, 0);
        reverb_sound(SOUND_Knife, 1500 * Side, 0, false, 2, 0.5);
        simple_sound(SOUND_Scare, 1500 * Side, 0, false, 0.75);
        DoorHasBeenOpenSinceAttackStart = false;
        Phase = "Attack";
    }
}

if (Phase == "Attack")
{
    if (!global.Doors[sign_to_binary(Side)])
    {
        DoorHasBeenOpenSinceAttackStart = true;
        DoorOpenFrames++;
    }
    else
    {
        DoorClosedFrames++;
    }
    
    var KillTime = lerp(KillTimeMax, KillTimeMin, AI / 20);
    
    if ((global.Doors[sign_to_binary(Side)] && DoorHasBeenOpenSinceAttackStart) || instance_exists(oLaserDoor))
    {
        HeadYVel = -12.5;
        HeadXVel = 3;
        HeadChoppedAngularVel = 5;
        Head.image_alpha = 0;
        HeadChopped.image_alpha = 1;
        reverb_sound(SOUND_HeadChoppedGore, 300 * Side, 0, false, 5, 0.75, 0.15);
        var ChosenVoiceclipIndex = irandom(array_length(SOUND_HeadChoppedVoice) - 1);
        reverb_sound(SOUND_HeadChoppedVoice[ChosenVoiceclipIndex], 300 * Side, 0, false, 1);
        block_tokens();
        clear_doorway(ID, Side);
        Phase = "HeadChoppedDelay";
        Frame = 0;
    }
    else if (DoorOpenFrames >= KillTime || DoorClosedFrames >= KnockDoorTime)
    {
        if (global.Doors[sign_to_binary(Side)])
        {
            if (!instance_exists(oLaserDoor))
            {
                var DrainAmount = PowerDrain;
                drain_power(DrainAmount);
                PowerDrain = min(PowerDrain + 1, 5);
                simple_sound(sfxPowerOn, 2000 * Side, 0, false, 100);
                
                with (instance_create_depth(30, 330, depth - 2, oTextPopup))
                {
                    Text = $"-{DrainAmount}%";
                }
            }
            
            reverb_sound(sfxWitheredFreddyBlocked, 1500 * Side, 0, false, 10, 0.25, 0.05);
            block_tokens();
            clear_doorway(ID, Side);
            EnterProgress = 0;
            Phase = "Reset";
        }
        else
        {
            Phase = "Kill";
        }
        
        Frame = 0;
        DoorClosedFrames = 0;
        DoorOpenFrames = 0;
    }
}

if (Phase == "HeadChoppedDelay")
{
    if (Frame >= 5)
    {
        Head.image_angle = 0;
        Phase = "HeadChopped";
    }
}

if (Phase == "HeadChopped")
{
    if (HeadYVel < 0)
    {
        HeadYVel += 0.75;
    }
    else
    {
        HeadYVel += 1;
    }
    
    var AnimDuration = 80;
    EnterProgress = 1 - ((Frame * 2.5) / AnimDuration);
    
    if (Frame >= (AnimDuration * 0.5))
    {
        SpriteIndex = 1;
    }
    
    if (Frame >= AnimDuration)
    {
        HeadChopped.image_alpha = 0;
        HeadPeekGrowFactor = 0;
        Phase = "Reset";
    }
}

if (Phase == "Kill")
{
    jumpscare(ID, Side, 0, true);
}

Frame++;
var WalkBobbingFactor = 0;

if (Phase == "Peeking In")
{
    WalkBobbingFactor = abs(sin(pi * (Frame / StepInterval)));
}

if (Phase == "Attack")
{
    ArmRaiseFactor = lerp(ArmRaiseFactor, 1, 0.275);
    HeadPeekGrowFactor = lerp(HeadPeekGrowFactor, 1, 0.275);
}

var TargetHeadAngle = 0;
var TargetBodyAngle = 0;
var TargetArmAngle = 180;
var TargetSlideInDist = 0;

if (Phase == "Attack" || Phase == "HeadChoppedDelay" || Phase == "HeadChopped")
{
    TargetHeadAngle = -60;
    TargetBodyAngle = 20;
    TargetArmAngle = -60;
    TargetSlideInDist = 170;
}

BodyTurnAngularVel = lerp(BodyTurnAngularVel, (TargetBodyAngle - BodyAngleOffset) * 0.5, 0.2);
HeadTurnAngularVel = lerp(HeadTurnAngularVel, (TargetHeadAngle - HeadAngleOffset) * 0.75, 0.25);
ArmTurnAngularVel = lerp(ArmTurnAngularVel, (TargetArmAngle - ArmAngleOffset) * 0.75, 0.25);
BodySlideInSpeed = lerp(BodySlideInSpeed, (TargetSlideInDist - BodySlideInOffset) * 0.4, 0.3);
BodyAngleOffset += BodyTurnAngularVel;
HeadAngleOffset += HeadTurnAngularVel;
ArmAngleOffset += ArmTurnAngularVel;
BodySlideInOffset += BodySlideInSpeed;
var BodyX = (Side == 1) ? 1856 : 832;
BodyX += (-200 + BodySlideInOffset);
var BodyY = 740 - (WalkBobbingFactor * WalkBobbingAmplitude);
var BodyA = BodyAngleOffset;
var HeadA = BodyA + HeadAngleOffset;
var ArmA = BodyA + ArmAngleOffset;
var HeadX = BodyX + rot_x(0, -70 * ScaleFactor, -BodyA);
var HeadY = BodyY + rot_y(0, -70 * ScaleFactor, -BodyA);
var ArmX = BodyX + rot_x(ArmOffsetX * ScaleFactor, ArmOffsetY * ScaleFactor, -BodyA);
var ArmY = BodyY + rot_y(ArmOffsetX * ScaleFactor, ArmOffsetY * ScaleFactor, -BodyA);
var BodyAlpha = EnterProgress / 0.8;
var HeadAlpha = EnterProgress / 0.8;
var ArmAlpha = EnterProgress / 0.8;

if (Phase == "HeadChopped")
{
    HeadX = Head.x + HeadXVel;
    HeadY = Head.y + HeadYVel;
    HeadA = Head.image_angle + HeadChoppedAngularVel;
    HeadAlpha = 0;
}

if (Phase == "Peeking In" || Phase == "Attack")
{
    ScaleFactor = lerp(ScaleFactor, 1, 0.1);
}

with (Body)
{
    x = BodyX;
    y = BodyY;
    image_alpha = BodyAlpha;
    image_angle = BodyA;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = other.SpriteIndex;
}

with (Head)
{
    x = HeadX;
    y = HeadY;
    image_angle = HeadA;
    image_alpha = HeadAlpha;
    image_xscale = other.ScaleFactor + (0.15 * other.HeadPeekGrowFactor);
    image_yscale = other.ScaleFactor + (0.15 * other.HeadPeekGrowFactor);
    image_index = other.SpriteIndex + ((other.Phase == "Attack") * 2);
}

with (HeadChopped)
{
    x = HeadX - 35;
    y = HeadY - 10;
    image_angle = HeadA - 90;
    image_xscale = other.ScaleFactor * 0.9;
    image_yscale = other.ScaleFactor * 0.9;
}

with (Arm)
{
    x = ArmX;
    y = ArmY;
    image_angle = ArmA;
    image_alpha = ArmAlpha;
    image_xscale = other.ScaleFactor;
    image_yscale = other.ScaleFactor;
    image_index = other.SpriteIndex;
}
