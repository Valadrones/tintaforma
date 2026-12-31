//controlando movimento
pega_input();
//checa_chao();
ativa_debug();
ajusta_escala();
movimento();

retorna_efeito_squash();

//rodando o meu estado
estado();

if (keyboard_check_pressed(ord("R")) && chao)
{
    estado = estado_powerup_inicio;
}


//if(jump)
//{
    //efeito_squash(1.5,.7);
//}