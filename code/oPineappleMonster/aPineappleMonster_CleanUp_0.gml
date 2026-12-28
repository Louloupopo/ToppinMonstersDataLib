/// IMPORT

sprite_delete(SPRITE_CamerasIdle);
sprite_delete(SPRITE_CamerasFlashedBody);
sprite_delete(SPRITE_CamerasFlashedHand);
sprite_delete(SPRITE_CamerasFlashedHead);
sprite_delete(SPRITE_CamRadar);
sprite_delete(SPRITE_Chomper);
skin_sound_delete_array([SOUND_Flashed, SOUND_ChomperHit]);
kill_all_chompers();

