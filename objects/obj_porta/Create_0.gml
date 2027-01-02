//ps_porta_abrindo
ps = part_system_create();
part_system_draw_order(ps, true);

//Emitter
ptype1 = part_type_create();
part_type_shape(ptype1, pt_shape_smoke);
part_type_size(ptype1, 1, 1, 0.1, 0);
part_type_scale(ptype1, 0.1, 0.1);
part_type_speed(ptype1, 0.1, 0.1, 0.01, 0);
part_type_direction(ptype1, 2, 181, 0, 0);
part_type_gravity(ptype1, 0, 270);
part_type_orientation(ptype1, 0, 0, 0, 0, false);
part_type_colour3(ptype1, $000000, $666666, $333333);
part_type_alpha3(ptype1, 1, 1, 0.239);
part_type_blend(ptype1, true);
part_type_life(ptype1, 20, 30);

//pemit1 = part_emitter_create(ps);
//part_emitter_region(ps, pemit1, -9.81155, 9.81155, -15.503545, -12.496455, ps_shape_rectangle, ps_distr_linear);
//part_emitter_stream(ps, pemit1, ptype1, 1);
//part_emitter_interval(ps, pemit1, 2, 4, time_source_units_frames);
//
//part_system_position(ps, room_width/2, room_height/2);


//estado = "fechada";

//maquina_estados = function ()
//{
    //switch(estado)
    //{
        //case "fechada":
        //{
            //
        //}
        //break;
        //
        //case "abrindo":
        //{
            //vspeed = -0.3;
            //if(y < ystart -32)
            //{
                //estado = "aberta";
            //}
        //}
        //break;
        //
        //case "aberta":
        //{
            //vspeed = 0;
        //}
        //break;
    //}
//}


//estado parada
estado_fechada = function ()
{

}

//estado abrindo
estado_abrindo = function()
{
    //vou subir
    vspeed = -0.3;
    screenshake(3);
    
    //if(!part_system_exists(ps))
    //{
        //ps = part_system_create(ps_porta_abrindo);
        //part_system_position(ps,x,y - sprite_height/2);
        //part_system_layer(ps,"particulas");
    //}
    var _x = x + random_range (-sprite_width/1.5, sprite_width/1.5);
    //criando minha particula manualmente
    part_particles_create(ps, _x, ystart - sprite_height,ptype1,1);

    x = xstart + random_range (-1,1);
    if(y < ystart -32)
    {
        estado = estado_aberta;
        
        alarm[0] = FPS;
    }
    
}

//estado aberta
estado_aberta = function()
{
    //ps = noone;
    //part_system_destroy(ps);
    vspeed = 0;
    x = xstart;
    
    
}


estado = estado_fechada;