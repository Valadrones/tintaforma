layer_sprite_create("decoracoes",x,y,spr_tocha);
//criando sistema de particulas
ps = part_system_create(ps_brilho_chamas);
part_system_position(ps,x,y);
part_system_layer(ps,"particulas");