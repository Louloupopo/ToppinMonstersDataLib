/// IMPORT

set_target_to_ui();
draw_outline(16777215, Sprite);
draw_sprite_ext(Sprite, image_index, x, y, image_xscale, image_yscale, 0, c_white, 1);
surface_reset_target();
