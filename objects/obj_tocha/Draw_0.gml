//var _teste = lerp (sin(2),sin(-2),1);
var _esc = random_range (0,.02);
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_brilho_tocha, 0, x, y, .3 + _esc, .3 + _esc, 0, c_orange, 0.2);
gpu_set_blendmode(bm_normal);

