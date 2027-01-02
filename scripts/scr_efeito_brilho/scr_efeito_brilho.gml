//usa no create
function inicia_efeito_brilho()
{
	//iniciando as variaveis
    xscale = 1;
    yscale = 1;
    dir = 0;
    
    cor_brilho = c_white;
    alpha_brilho = 0;
}

//usa no step
function aplica_efeito_brilho(_cor = c_white, _valor = 1)
{
    alpha_brilho = _valor;
    cor_brilho = _cor;
}

//usa no step
function retorna_efeito_brilho(_vel = 0.1)
{
    alpha_brilho = lerp(alpha_brilho,0,_vel);
}

//
function desenha_efeito_brilho()
{ 
    if(alpha_brilho <= 0.01) return;
        
    shader_set(sh_muda_cor);
    draw_sprite_ext(sprite_index,image_index,x,y,xscale * dir,yscale,image_angle,cor_brilho,alpha_brilho);
    shader_reset();
}