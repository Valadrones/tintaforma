#region Variáveis
//variáveis de movimento
velh        = 0;
max_velh    = 2;
velv        = 0;
max_velv    = 5;
grav        = 0.3;

//variaveis do level?
chao = false;

//inputs de movimento
right = false;
left  = false;
jump  = false;

//variaveis dos estados
estado = noone;

#endregion

#region Métodos
//metodo para pegar inputs
pega_input = function()
{
    //right = keyboard_set_map(ord("D"),vk_right);
    //left = keyboard_set_map(ord("A"),vk_left);
    right = keyboard_check(vk_right);
    left = keyboard_check(vk_left);
    jump = keyboard_check_pressed(vk_space);
    


    
}


//metodo de movimentação
aplica_velocidade = function()
{
    //checando se estou no chao
    checa_chao();
    
    //aplicando os inputs na velh
    velh = (right - left) * max_velh;

    //aplicando a gravidade
    if (!chao)
    {
        velv += grav;
    }
    else 
    {
    	velv = 0;
        
        y = round(y);
        
        //fazendo o player pular com ESPAÇO
        if(sprite_index = spr_tinta) return;

        if(jump)
        {
           velv = -max_velv;
        }
    }
}

ajusta_escala = function ()
{
    //se apertei para esquerda olho para esquerda
    //if (velh < 0) image_xscale =-1;
    ////se apertei para direita olho para direita    
    //if (velh > 0) image_xscale =1;    
    
    //forma diferente de fazer
    if (velh != 0)
    {
        image_xscale = sign(velh);
    }    

}

movimento = function()
{
    //usando o move and collide horizontal
    move_and_collide(velh,0,obj_parede,4);
    //usando o move and collide vertical
    move_and_collide(0, velv,obj_parede,48);
}

//metodo pra saber se estou no chão
checa_chao = function()
{
    chao = place_meeting(x,y + 1,obj_parede);
}

//metodo troca sprite
troca_sprite = function(_sprite = spr_parede)
{
    //checando se ainda não estou com a sprite correta
    if (sprite_index != _sprite)
    {
        //troco a sprite
        sprite_index = _sprite;
        //zero a animação
        image_index = 0;
    }
}

//metodo pra checar se animação acabou, vai retornar true se a animação acabou
acabou_animacao = function()
{
    var _spd = sprite_get_speed(sprite_index) / FPS;
    if (image_index + _spd >= image_number)
    {
        return true;
    }
}


//metodos dos estados

estado_parado = function()
{
    velv = 0;
    velh = 0;
    aplica_velocidade();
    

    //trocando a sprite
    troca_sprite(spr_player_idle);
    //eu mudo para estado movendo
    //if(right xor left) estado = estado_movendo;
    if(right != left) estado = estado_movendo;
    //eu mudo para o estado pulo
    if(jump) 
    {
        estado = estado_pulo;
        instance_create_depth(x,y,depth -1,obj_pulo_particula);
    }
    //eu mudo pro estado de pulo se estou no ar    
    if(!chao) estado = estado_pulo;
}


estado_movendo = function()
{
    aplica_velocidade();
    
    //trocando a sprite
    troca_sprite(spr_player_move);
    //voltando para estado de parado
    if(velh == 0) estado = estado_parado;
    //eu mudo para o estado pulo
    if(jump) 
    {
        estado = estado_pulo;
        instance_create_depth(x,y,depth -1,obj_pulo_particula);
    }
    
}

estado_pulo = function()
{
    aplica_velocidade();
    
    //trocando a sprite
    if(velv<0) 
    {
        troca_sprite(spr_player_jump_cima); 
    }
    else 
    {
        troca_sprite(spr_player_jump_baixo);
    }
    //se estou tocando o chão, volto pra parado    
    if(chao) 
    {
        estado = estado_parado;
        instance_create_depth(x,y,depth -1,obj_pouso_particula);
    }    

    
    
}

estado_powerup_inicio = function ()
{
    troca_sprite(spr_player_porwerup_inicio);
    velh = 0;
    //indo para o meio da animação
    if(acabou_animacao())
    {
        estado = estado_powerup_meio;
    }
}

estado_powerup_meio = function ()
{
    troca_sprite(spr_player_powerup_meio);
    
    //indo para o fim da animação
    if(acabou_animacao())
    {
        estado = estado_powerup_final;
    }
}

estado_powerup_final = function ()
{
    troca_sprite(spr_player_porwerup_final);   
    
    //voltando pro estado parado
    if(acabou_animacao())
    {
        estado = estado_parado;
    }
}

estado_tinta_entrar = function ()
{
    troca_sprite(spr_player_tinta_entrar);
    if(acabou_animacao())
    {
        estado = estado_na_tinta;
    }
}

estado_na_tinta = function ()
{
    troca_sprite(spr_tinta);
    aplica_velocidade();
    if(keyboard_check_pressed(vk_shift))
    {
        estado = estado_tinta_sair;
    }
}


estado_tinta_sair = function ()
{
    troca_sprite(spr_player_tinta_sair);
    if(acabou_animacao())
    {
        estado = estado_parado;
    }
}

#endregion

#region debug

view_player = noone;

//metodo de debug do jogo
roda_debug = function()
{


    
    show_debug_overlay(1);

    //criando osa debugs dentro do view
    view_player = dbg_view("View Player", 1, 40, 80, 300, 400)
    //vendo informações de debug
    dbg_watch(ref_create(id, "y"), "Y");
    dbg_watch(ref_create(id, "estado"), "Estado Atual");
    dbg_watch(ref_create(id, "velv"), "Velocidade Vertical");
    dbg_watch(ref_create(id, "velh"), "Velocidade Horizontal");
    
    dbg_slider(ref_create(id, "max_velv"),0,20,"Força de Pulo",.1)
    dbg_slider(ref_create(id, "grav"), 0, 1, "Gravidade",.1)        


}

ativa_debug = function()
{
    //só rodo os codigos se o jogo está no modo debug
    if (!DEBUG_MODE) return;
    
    
    //alterando modo debug
    if (keyboard_check_pressed(vk_tab))
    {
        global.debug = !global.debug;
        
        //se o jogo está no modo debug, eu rodo o debug
        if(global.debug)
        {
            roda_debug();
        }
        else 
        {
            //desativa overlay
        	show_debug_overlay(0);
            //se minha view existe e não estou no modo debug, eu deleto ela
            if (dbg_view_exists(view_player))
            {
                dbg_view_delete(view_player)
            }
        }
    } 
        

}

#endregion

//As últimas coisas q eu faço no meu create
//Definindo estado inicial do player
estado = estado_parado;
