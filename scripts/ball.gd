extends CharacterBody2D

var ball_speed = 200
var dir = Vector2.DOWN
var is_active = true


func _ready():
	velocity = Vector2(ball_speed * -1, ball_speed)
		
func _physics_process(delta: float) -> void:
	#print(delta)
	if is_active:
		
		var collision = move_and_collide(velocity * delta)
		
		if collision:
			#paddle hit collision check
			if collision.get_collider() == $"../Paddle":
				#add the functionality like in the pong game on the paddle
				#if the top part of the paddle is hit, the ball bounces off in that direction vice versa
				pass
				#var p_width = $"../Paddle".get
			#print(collision.get_collider())
			velocity = velocity.bounce(collision.get_normal())
			
		#ball hit collision check
			if collision.get_collider().has_method("hit"):
				collision.get_collider().hit()
			
		if (velocity.y > 0 and velocity.y < 100):
			velocity.y = -200
			
		if velocity.x == 0:
			velocity.x = -200
	
func _on_death_zone_body_entered(body: Node2D) -> void:
	restart_game()
	
func restart_game():
	GameManager.score = 0
	GameManager.level = 1
	get_tree().reload_current_scene()
	
