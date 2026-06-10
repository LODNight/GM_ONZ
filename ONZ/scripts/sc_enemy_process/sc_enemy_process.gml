
/// Thay đổi trạng thái nhân vật
function enemy_state(){
	
    switch(state){

        case ENEMY_STATE.IDLE:
            sprite_index = sprite_idle;
        break;


        case ENEMY_STATE.CHASE:
            sprite_index = sprite_walk;
        break;

        case ENEMY_STATE.ATTACK:
            sprite_index = sprite_attack;
        break;


        case ENEMY_STATE.HURT:
            sprite_index = sprite_hurt;
        break;


        case ENEMY_STATE.DEATH:
            sprite_index = sprite_death;
        break;
    }
}

/// AI cho quái cận chiến
function enemy_ai_melee() {
    // Only process AI if not dying
    if (state != ENEMY_STATE.DEATH) {

        // Reduce cooldowns
        if (attack_timer > 0) attack_timer--;

        switch (state) {
            case ENEMY_STATE.IDLE:
                hsp = 0; // Stop moving
                
                // Check if player is near
                if (instance_exists(obj_player)) {
                    var dist = point_distance(x, y, obj_player.x, obj_player.y);
                    if (dist <= chase_range) {
                        state = ENEMY_STATE.CHASE;
                    }
                }
                break;

            case ENEMY_STATE.CHASE:
                if (instance_exists(obj_player)) {
                    var dist = point_distance(x, y, obj_player.x, obj_player.y);
                    
                    if (dist <= attack_range) {
                        hsp = 0; // Stop moving if close enough
                        if (attack_timer <= 0) {
                            // Switch to attack
                            state = ENEMY_STATE.ATTACK;
                            image_index = 0;
                        }
                    } else if (dist > chase_range) {
                        // Player escaped
                        state = ENEMY_STATE.IDLE;
                    } else {
                        // Move towards player
                        var dir = sign(obj_player.x - x);
                        if (dir != 0) facing = dir;
                        hsp = facing * move_speed;
                    }
                } else {
                    state = ENEMY_STATE.IDLE;
                }
                break;

            case ENEMY_STATE.ATTACK:
                // Stop moving while attacking
                hsp = 0;

                // Wait until the attack animation finishes
                if (image_index >= image_number - 1) {
                    if (instance_exists(obj_player)) {
                        var dist = point_distance(x, y, obj_player.x, obj_player.y);
                        if (dist <= attack_range) {
                            // obj_player.hp -= damage; // Apply damage to player
                        }
                    }
                    
                    attack_timer = attack_cooldown;
                    state = ENEMY_STATE.IDLE;
                }
                break;

            case ENEMY_STATE.HURT:
                // Hurt state lasts until timer runs out
                if (hurt_timer > 0) {
                    hurt_timer--;
                } else {
                    state = ENEMY_STATE.IDLE;
                }
                break;
        }
    }

    // Update facing direction
    if (facing != 0) {
        image_xscale = facing * abs(image_xscale);
    }
}

function enemy_move_xy_collision(){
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


