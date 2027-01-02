//só vou rodar meu codigo se tenho um alvo
if (!alvo)exit;
    
image_alpha = speed/8;
//image_xscale = lerp (image_xscale, speed * 4, 0.1);
//image_angle = direction;

//preciso perder velocidade
if(voltar == false)
{
    speed -= 0.1;
    if(speed <= 0)
    {
        voltar = true; 
        
        var _x = alvo.x + random_range(-5, 5);
        var _y = alvo.y - 10 + random_range (-10,10);
        var _dir = point_direction(x,y,_x,_y);
        direction = _dir       
        //var _x = alvo.x + random_range(-5, 5);
        //var _y = alvo.y - 10 + random_range (-10,10);
        //var _dir = point_direction(x,y,_x,_y);
        //direction = _dir
    }
}
else
{
    speed += 0.2;

    
    var _player = instance_place(x,y,obj_player);

    if (_player)
    {
        with(_player)
        {
            var _xscale = random_range(-0.1,0.3);
            var _yscale = random_range(-0.1,0.3);
            efeito_squash(1 +_xscale,1+_yscale);
            var _forca = random_range (0.5,1);
            aplica_efeito_brilho(c_aqua, _forca);
        }
        
        //dando screenshake
        screenshake(3);

        instance_destroy();
    }
}

//if (x == alvo.x)
//{
    ////instance_destroy();
//}
//
