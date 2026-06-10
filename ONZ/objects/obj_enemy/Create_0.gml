
// =========================
// PHYSICS
// =========================
hsp = 0;
vsp = 0;
grv = 0.8;
max_fall = 12;


// =========================
// STATE
// =========================
state = ENEMY_STATE.IDLE;
facing = 1;

// =========================
// KNOCKBACK & HURT
// =========================
knockback_speed = 0;
knockback_fric = 0.5;
hurt_timer = 0;

// =========================
// COLLISIONS
// =========================
tilemap = layer_tilemap_get_id("tl_ground");
