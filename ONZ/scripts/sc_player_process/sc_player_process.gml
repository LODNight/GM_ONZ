/// Khai báo các keyboard
function input(){

	_left   = keyboard_check(ord("A"));
	_right  = keyboard_check(ord("D"));

	_jump   = keyboard_check_pressed(ord("W"));
	_down   = keyboard_check(ord("S"));

	_attack = keyboard_check_pressed(vk_space);


}


/// Thay đổi trạng thái nhân vật
function player_state(){
	
    switch(state){

        case PLAYER_STATE.IDLE:
            sprite_index = sprite_idle;
        break;


        case PLAYER_STATE.RUN:
            sprite_index = sprite_run;
        break;


        case PLAYER_STATE.JUMP:
            sprite_index = sprite_jump;
        break;


        case PLAYER_STATE.FALL:
            sprite_index = sprite_fall;
        break;


        case PLAYER_STATE.ATTACK:
            sprite_index = sprite_attack_1;
        break;


        case PLAYER_STATE.HURT:
            sprite_index = sprite_hurt;
        break;


        case PLAYER_STATE.DEATH:
            sprite_index = sprite_death;
        break;
    }
}

/// Xử lý va chạm x y
function move_xy_collision(){
	// =====================================================
	// HORIZONTAL COLLISION
	// =====================================================
	if (place_meeting(x + hsp, y, tilemap)) {
	    var _sign = sign(hsp);


	    while (!place_meeting(x + _sign, y, tilemap)) {
	        x += _sign;
	    }

	    hsp = 0;
	}

	x += hsp;


	// =====================================================
	// VERTICAL COLLISION
	// =====================================================
	if (place_meeting(x, y + vsp, tilemap)) {
	    var _sign = sign(vsp);


	    while (!place_meeting(x, y + _sign, tilemap)) {
	        y += _sign;
	    }

	    vsp = 0;
	}

	y += vsp;
	
}

/// Xử lý sự kiện attack
function sc_attack(){
	// =====================================================
	// ATTACK
	// =====================================================
	if (_attack && !is_attacking) {

	    is_attacking = true;
	    image_index = 0; // Reset animation frame

	    state = PLAYER_STATE.ATTACK;
	}


	if (is_attacking) {

	    hsp = 0;

	    // Wait until the attack animation finishes
	    if (image_index >= image_number - 1) {
	        is_attacking = false;
	    }
	}
	
}


