enum PLAYER_STATE {
    IDLE,
    RUN,
    JUMP,
    FALL,
    ATTACK,
    HURT,
    DEATH
}

enum ENEMY_STATE {
    IDLE,
    CHASE,
    ATTACK,
    HURT,
    DEATH
}

/// @function approach(a, b, amount)
function approach(a, b, amount) {
    if (a < b) {
        return min(a + amount, b);
    } else {
        return max(a - amount, b);
    }
}