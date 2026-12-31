function inicia_efeito_squash()
{
	//iniciando as variaveis
	xscale = image_xscale;
	yscale = image_yscale;
}


//vai definir o valor que vai ter o meu "amassar"
function efeito_squash(_xscale = image_xscale, _yscale = image_yscale)
{
	xscale = _xscale;
	yscale = _yscale;
}

function retorna_efeito_squash(_qtd = .1)
{
	xscale = lerp(xscale, image_xscale, _qtd);
	yscale = lerp(yscale, image_yscale, _qtd);
}

function desenha_efeito_squash()
{
	draw_sprite_ext(sprite_index,image_index,x,y,xscale,yscale,image_angle,image_blend,image_alpha);	
}