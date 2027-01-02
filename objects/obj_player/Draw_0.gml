//Me desenhando
//draw_self();

draw_sprite_ext(sprite_index,image_index,x,y,xscale * dir,yscale,image_angle,image_blend,image_alpha);

desenha_efeito_brilho();


if(global.debug)
{
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);    
}


//desenha_efeito_squash();
//desenhando minha velv
//draw_text(x,y - 30, image_index);