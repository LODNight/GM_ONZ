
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
						var _x_diff = obj_player.x - x;
						
						if (abs(_x_diff) <= move_speed) {
						    // Nếu đã ở ngay trên/dưới player (trục x rất gần) thì không di chuyển ngang nữa để tránh giật trái phải
						    hsp = 0;
						} else {
						    var dir = sign(_x_diff);
						    facing = dir;
						    
						    var _next_x = x + (facing * move_speed);
						    var _bbox_side = (facing == 1) ? bbox_right : bbox_left;
						    var _has_ground = tilemap_get_at_pixel(tilemap, _bbox_side + (facing * move_speed), bbox_bottom + 1) != 0;
						    
						    if (_has_ground && !place_meeting(_next_x, y, tilemap)) {
						        hsp = facing * move_speed; 
						    } else {
						        hsp = 0; 
						        state = ENEMY_STATE.IDLE; 
						    }
						}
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
                            if (obj_player.state != PLAYER_STATE.DEATH) {
                                obj_player.hp -= damage; // Apply damage to player
                                
                                var _dmg_text = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_damage_text);
                                _dmg_text.damage = damage;
                                
                                var _dir = sign(obj_player.x - x);
                                if (_dir == 0) _dir = 1;
                                
                                obj_player.knockback_speed = _dir * 4;
                                obj_player.hurt_timer = 20;
                                obj_player.state = PLAYER_STATE.HURT;
                                obj_player.image_index = 0;
                                
                                if (obj_player.hp <= 0) {
                                    obj_player.state = PLAYER_STATE.DEATH;
                                }
                            }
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
    } else {
        // Ngừng di chuyển khi chết
        hsp = 0;
        
        // Đợi animation chết chạy xong thì destroy
        if (image_index >= image_number - 1) {
            instance_destroy();
        }
    }

    // Update facing direction
    if (facing != 0) {
        image_xscale = facing * abs(image_xscale);
    }
}

/// Xử lý va chạm giữa nhân vật với các vật thể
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


