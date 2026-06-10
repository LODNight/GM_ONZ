
// =====================================================
// GRAVITY
// =====================================================
vsp += grv;

if (vsp > max_fall) {
    vsp = max_fall;
}

// Apply knockback if any
if (knockback_speed != 0) {
    hsp = knockback_speed;
    knockback_speed = approach(knockback_speed, 0, knockback_fric);
}

// =====================================================
// COLLISION
// =====================================================
enemy_move_xy_collision();
