/// @description TinyRed Step Event

// Inherit the parent event (Gravity & Collision)
event_inherited();

// Execute specific AI logic
enemy_ai_melee();

// Update animations
enemy_state(self);
