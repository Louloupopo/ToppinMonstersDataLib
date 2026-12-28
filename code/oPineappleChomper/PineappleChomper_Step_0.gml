/// IMPORT


var Contact = false;

if (point_distance(global.MouseX, global.MouseY, x, y) <= HitRadius)
{
    Contact = true;
}

if (DrainDelay <= 0)
{
    if (Contact)
    {
        audio_play_sound(Owner.SOUND_ChomperHit, 5, false, 0.5);
        DrainDelay = BaseDrainDelay;
        var DrainAmount = round_step(global.NightSpeedup / 3, 0.01);
        
        with (instance_create_depth(x, y, depth - 2, oTextPopup))
        {
            Text = $"-{DrainAmount}%";
            Frame = 45;
        }
        
        drain_power(DrainAmount);
    }
}
else
{
    DrainDelay -= 0.016666666666666666;
}

Frame++;
image_index = (Frame * 0.2) % 4;
x += (MovementSpeed * -Side);
MovementSpeed += Acceleration;

if ((Side == -1 && x > RightX) || (Side == 1 && x < LeftX))
{
    instance_destroy(self);
}
