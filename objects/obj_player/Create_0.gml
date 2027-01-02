//iniciando coisas?
inicia_efeito_squash();
inicia_efeito_brilho();


#region Variáveis
//variáveis de movimento
velh        = 0;
max_velh    = 2;
velv        = 0;
max_velv    = 5;
grav        = 0.3;

//variaveis do player
cor_brilho = c_white;
alpha_brilho = 0;

//variavel de estado
estado = noone;

//variaveis do level?
chao = false;
chaotinta = false;
chaves = 0;

tile_set_tinta = layer_tilemap_get_id("tl_tinta");

//inputs de movimento
right = false;
left  = false;
down = false;
jump  = false;
paint = false;

//variaveis de powerup
power_tinta = false;
power_pulo_duplo = false;
power_kamehameha = false;

//pegando minha layer
var _layer = layer_tilemap_get_id("tl_level");
//variavel com minha lista de colisões
colisoes = [obj_parede,_layer];





//direção que estou olhando
dir = 1;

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
    paint = keyboard_check_pressed(vk_shift);
    down = keyboard_check(vk_down);

    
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
        if(sprite_index = spr_player_tinta_loop) return;

        if(jump)
        {
           velv = -max_velv;
        }
    }
    
    //limitando a velocidade vertical do player
    velv = clamp(velv,-max_velv,max_velv);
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
        dir = sign(velh);
    }    

}

movimento = function()
{
    //usando o move and collide horizontal
    move_and_collide(velh,0,colisoes,4);
    //usando o move and collide vertical
    move_and_collide(0, velv,colisoes,48);
}

//metodo pra saber se estou no chão
checa_chao = function()
{
    chao = place_meeting(x,y + 1,colisoes);
    chaotinta = place_meeting(x,y+1,tile_set_tinta);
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

//pegando poewrup
pega_powerup = function()
{
    estado = estado_powerup_inicio;
    
    //avisando que eu posso usar o powerup
}

//pegando chaves
pega_chave = function ()
{
    chaves++;
}


abre_porta = function()
{
    //checando se tem colisão com uma porta
    var _porta = instance_place(x +velh,y, obj_porta);
    
    //se houve colisão com porta
    if (_porta)
    {
        
        //checando se tem chaves
        if (chaves >0 && _porta.estado == _porta.estado_fechada)
        {
            //vou destruir a porta
            _porta.estado = _porta.estado_abrindo;
            //perco minha chave
            chaves--;
        }
        //if (chaves >0 && _porta.estado == "fechada")
        //{
            ////vou destruir a porta
            //_porta.estado = "abrindo";
            ////perco minha chave
            //chaves--;
        //}        
        
    }
    
}

//metodos dos estados

estado_parado = function()
{
    velv = 0;
    velh = 0;
    aplica_velocidade();
    abre_porta();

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
        efeito_squash(.5,1.5);
    }
    //eu mudo pro estado de pulo se estou no ar    
    if(!chao) estado = estado_pulo;
    
    //eu entro na tinta    
    if(paint && power_tinta && chaotinta)
    {
        estado = estado_tinta_entrar;
    }
    
    //solução pra descer da plataforma apertando pra baixo 
    if(down)
    {
        global.colide = false;    
        
        //checando se tem colisao

        if(array_contains(colisoes,obj_parede_one_way))
        { 
            var _ind = array_get_index(colisoes,obj_parede_one_way);            
            array_delete(colisoes,_ind,1);
            
        }

    }
    //if(down==0) 
    //{
    	//global.colide = true;
        //if(!place_meeting(x,y,obj_parede_one_way))
        //{
            //
            //if(!array_contains(colisoes,obj_parede_one_way))
            //{
                //if(global.colide)
                //{
                    //array_push(colisoes,obj_parede_one_way);
                //}              
            //}
//
            ////colisoes[2] = obj_parede_one_way;    
        //}
    //}
}


estado_movendo = function()
{
    aplica_velocidade();
    abre_porta();
    //trocando a sprite
    troca_sprite(spr_player_move);
    var _em_cima_one_way = place_meeting(x,y+1,obj_parede_one_way);
    //voltando para estado de parado
    if(velh == 0) estado = estado_parado;
    if(velh != 0 && !_em_cima_one_way)
    {
        if(array_contains(colisoes,obj_parede_one_way))
        { 
            var _ind = array_get_index(colisoes,obj_parede_one_way);
            array_delete(colisoes,_ind,1);
            
        }
    }
        
    //eu mudo para o estado pulo
    if(jump) 
    {
        estado = estado_pulo;
        instance_create_depth(x,y,depth -1,obj_pulo_particula);
        efeito_squash(.5,1.5);
    }
    
    //eu mudo pro estado de pulo se estou no ar    
    if(!chao) estado = estado_pulo; 
       
    if(paint && power_tinta && chaotinta)
    {
        estado = estado_tinta_entrar;
    }
}

estado_pulo = function()
{
    aplica_velocidade();
    
    //trocando a sprite
    if(velv<0) 
    {
        troca_sprite(spr_player_jump_cima); 
        //se o obj_parede_one_way existe no array, eu removo ele
        if(array_contains(colisoes,obj_parede_one_way))
        {
            //achando a posição do parede one way
            var _ind = array_get_index(colisoes,obj_parede_one_way);
            //removendo das colisoes
            array_delete(colisoes,_ind,1);
        }
    }
    else 
    {
        troca_sprite(spr_player_jump_baixo);
        //se não estou tocando na parede one way
    
        if(!place_meeting(x,y,obj_parede_one_way))
        {
            
            if(!array_contains(colisoes,obj_parede_one_way))
            {
                if(global.colide)
                {
                    array_push(colisoes,obj_parede_one_way);
                }              
            }

            //colisoes[2] = obj_parede_one_way;    
        }
    if(!place_meeting(x,y,obj_parede_one_way) && !down) global.colide = true;
    }
    //se estou tocando o chão, volto pra parado    
    if(chao) 
    {
        estado = estado_parado;
        instance_create_depth(x,y,depth -1,obj_pouso_particula);
        efeito_squash(1.5,.5);
    }    

    
    
}

estado_powerup_inicio = function ()
{
    troca_sprite(spr_player_porwerup_inicio);
    velh = 0;
    velv = 0;

    //indo para o meio da animação
    if(acabou_animacao())
    {
        estado = estado_powerup_meio;
    }
}

estado_powerup_meio = function ()
{
    troca_sprite(spr_player_powerup_meio);
    
    //if(image_index == image_number)
    //{
        //image_speed = 0;
    //}
    //só vou sair do powerupmeio se nao existe mais particula de powerup
    if(!instance_exists(obj_particula_powerup))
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
    velh = 0;
    troca_sprite(spr_player_tinta_entrar);
    
    //trocando a mascara de colisao
    mask_index = spr_player_tinta_loop;
    
    //se minha particula não existe, eu crio ela
    if (!instance_exists(obj_tinta_entrar_particula))
    {
        instance_create_depth(x,y,depth -1, obj_tinta_entrar_particula);
    }

    if(acabou_animacao())
    {
        estado = estado_tinta_loop;
    }
}

estado_tinta_loop = function ()
{
    troca_sprite(spr_player_tinta_loop);
    aplica_velocidade();
    
    
    var _parar = !place_meeting(x + ((velh/max_velh) * 21), y+1, tile_set_tinta);
    if (_parar)
    {
        velh=0;
    }
    
    var _naosai = !place_meeting(x,y-25,colisoes);
        
    if(paint && _naosai)
    {
        estado = estado_tinta_sair;
        instance_create_depth(x,y,depth-1,obj_tinta_sair_particula);
    }
}


estado_tinta_sair = function ()
{
    velh=0;
    
    mask_index = spr_player_idle;
    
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
    dbg_watch(ref_create(id, "down"), "Estado Atual");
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
