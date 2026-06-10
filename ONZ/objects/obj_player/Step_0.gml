// INPUT
input()

// =====================================================
// CHECK GROUND
// =====================================================
var grounded = place_meeting(x, y + 1, tilemap);


// =====================================================
// COYOTE TIME
// =====================================================
if (grounded) {
    coyote_timer = coyote_time;
} else {
    coyote_timer--;
}


// =====================================================
// JUMP BUFFER
// =====================================================
if (_jump) {
    jump_buffer_timer = jump_buffer;
} else {
    jump_buffer_timer--;
}


// =====================================================
// GRAVITY
// =====================================================
vsp += grv;

if (vsp > max_fall) {
    vsp = max_fall;
}


// =====================================================
// JUMP
// =====================================================
if (jump_buffer_timer > 0 && coyote_timer > 0) {

    vsp = jump_power;

    jump_buffer_timer = 0;
    coyote_timer = 0;
}


// =====================================================
// HORIZONTAL MOVE
// =====================================================
hsp = (_right - _left) * move_speed;


// =====================================================
// FACE DIRECTION
// =====================================================
if (hsp != 0) {
    facing = sign(hsp);
}

image_xscale = facing * size_i;


sc_attack()

// Movement XY Collision
move_xy_collision()

// =====================================================
// DROP DOWN PLATFORM
// =====================================================
// Dùng cho one-way platform sau này
if (_down) {

}


// =====================================================
// STATE MACHINE
// =====================================================
if (state != PLAYER_STATE.DEATH
&& state != PLAYER_STATE.HURT
&& !is_attacking)
{
    if (!grounded) {

        if (vsp < 0) {
            state = PLAYER_STATE.JUMP;
        } else {
            state = PLAYER_STATE.FALL;
        }

    } else {

        if (hsp == 0) {
            state = PLAYER_STATE.IDLE;
        } else {
            state = PLAYER_STATE.RUN;
        }
    }
}


// =====================================================
// UPDATE SPRITE
// =====================================================
player_state();