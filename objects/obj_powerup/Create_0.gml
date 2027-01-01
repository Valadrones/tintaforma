//identificando quem é o player
alvo = noone;


//indo para acabeça do player?
movendo = function()
{
    //eu só rodo SE eu tiver um alvo
    if(!alvo)return;
        
    //esse código só roda se eu tiver um alvo
    x = alvo.x;
    y = alvo.y - 34;
}

//explosao de particulas
explosao = function()
{
    //criando 20 paritculas
    repeat(50)
    {
        var _vel = random_range(3,5);
        var _dir = random(359);
        var _part = instance_create_depth(x,y,depth-1,obj_particula_powerup);
        _part.speed = _vel;
        _part.direction = _dir;
        
        _part.alvo = alvo;
    }
}
