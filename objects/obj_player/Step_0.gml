//controlando movimento
pega_input();
checa_chao();
ativa_debug();
movimento();

//rodando o meu estado
estado();

if (keyboard_check_pressed(ord("R")) && chao)
{
    estado = estado_powerup_inicio;
}

if(keyboard_check_pressed(vk_control))
{
    estado = estado_entrando_tinta;
}