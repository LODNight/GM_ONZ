
// =========================
// MOVE
// =========================
move_speed = 4;
jump_power = -12;
grv        = 0.8;
max_fall   = 12;


// =========================
// PHYSICS
// =========================
hsp = 0;
vsp = 0;

hp = 10;
max_hp = 10;
damage = 2;

// =========================
// KNOCKBACK & HURT
// =========================
knockback_speed = 0;
knockback_fric = 0.5;
hurt_timer = 0;


// =========================
// JUMP SYSTEM
// =========================
coyote_time = 6;
coyote_timer = 0;

jump_buffer = 6;
jump_buffer_timer = 0;


// =========================
// STATE
// =========================
state = PLAYER_STATE.IDLE;

facing = 1;


// =========================
// SCALE
// =========================
size_i = 1;

image_xscale = size_i;
image_yscale = size_i;


// =========================
// ATTACK
// =========================
is_attacking = false;
attack_timer = 0;
attack_range = 30

// =========================
// COLLISIONS
// =========================
tilemap = layer_tilemap_get_id("tl_ground");