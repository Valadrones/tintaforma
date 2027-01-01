//avisando que o player é o meu alvo


//instance_destroy();

if (alvo == noone) 
{
    other.pega_powerup();
    alvo = other.id;
    
    movendo();
    explosao();
    
    //avisando o player que pode usar o powerup da tinta
    
    other.power_tinta = true;
}


