/// IMPORT

image_speed = 0;
image_xscale = -Side;
Frame = 0;
Sprite = Owner.SPRITE_Chomper;
CanDrain = false;
BaseDrainDelay = 1;
DrainDelay = BaseDrainDelay;
MovementSpeed = 2;
Acceleration = 0.05;
HitRadius = 17;
CurrentPhase = "Entrance";
LeftX = -50;
RightX = 690;
HighYRange = 20;
LowYRange = 340;
x = (Side == -1) ? LeftX : RightX;
y = random_range(LowYRange, HighYRange);

kill = function()
{
    instance_destroy(self);
};
