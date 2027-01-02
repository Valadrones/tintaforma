//controlando movimento
pega_input();
//checa_chao();
ativa_debug();
ajusta_escala();
movimento();
retorna_efeito_squash();
retorna_efeito_brilho();
//retornando alpha brilho a zero
alpha_brilho = lerp(alpha_brilho,0,.1);

//rodando o meu estado
estado();



if (keyboard_check_pressed(ord("R")))
{
    room_restart();
}

if (keyboard_check_pressed(ord("T")))
{
    game_restart();
}


//if(jump)
//{
    //efeito_squash(1.5,.7);
//}

        //if(!place_meeting(x,y,obj_parede_one_way))
        //{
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