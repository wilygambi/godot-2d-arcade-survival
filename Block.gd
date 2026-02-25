extends CharacterBody2D

const FALL_SPEED = 300

func _physics_process(delta):
    velocity.y = FALL_SPEED
    move_and_slide()

    if position.y > 600:
        queue_free()