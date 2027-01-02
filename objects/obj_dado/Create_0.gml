//definindo estado inicial
estado = noone;

timer = tempo_inicial;

contador_estado = function(_estado_destino = estado_setinha)
{
    timer --;
    
    if (timer <= 0)
    {
        timer = tempo;
        estado = _estado_destino;
    }
}



//metodo estado setinha
estado_setinha = function()
{
    image_index = 0;
    
    mask_index = sprite_index;
    
    contador_estado(estado_seta_para_xis);
}

estado_seta_para_xis = function()
{
    if(image_index = 8) estado = estado_xis;
}

//estado do xis
estado_xis = function()
{
    image_index = 8;   
    
    mask_index = spr_vazio;
    
    contador_estado(estado_xis_para_seta);
    
}

estado_xis_para_seta = function()
{
    if(image_index >= image_number - 1) estado = estado_setinha;
}


estado = estado_setinha
if(estado_inicial =="estado_xis")
{
    estado = estado_xis;
}
