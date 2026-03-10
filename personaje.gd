extends CharacterBody2D

var rapidez = 200

# Usamos $ para referenciarnos al nodo visual que creamos
@onready var animacion = $AnimatedSprite2D

func _physics_process(delta):
    # 1. Calculamos el movimiento (lo que ya hicimos)
    var direccion = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    velocity = direccion * rapidez
    move_and_slide()

    # 2. Lógica de animación usando if / elif / else
    if velocity.x > 0:
        animacion.play("caminar_derecha")
    elif velocity.x < 0:
        animacion.play("caminar_izquierda")
    elif velocity.y > 0: # En Godot, la 'Y' positiva es hacia abajo
        animacion.play("caminar_abajo")
    elif velocity.y < 0: # Y la 'Y' negativa es hacia arriba
        animacion.play("caminar_arriba")
    else:
        # Si la velocidad es 0 en todos lados, el personaje está quieto
        animacion.play("reposo")