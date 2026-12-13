// Inimigo básico: Errante lunar.
hp_max = 55;
hp = hp_max;
ouro_drop = 10;
essencia_drop = 3;
xp_drop = 8;
resistencia_fogo = false;
resistencia_gelo = false;
ultimo_atacante = noone;
ultimo_elemento = "nenhum";
flash_hit = 0;
anim_hit = 0;
anim_shake = 0;
anim_clock = random(6.28);
death_timer = 0;
morrendo = false;

// Animação idle em velocidade mais legível.
image_speed = 0.12;
