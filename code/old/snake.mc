{
    GAME_RUNNING = true

    write_char 'S'
    write_char 'C'
    write_char 'O'
    write_char 'R'
    write_char 'E'
    push_chars

    print_num 0
    SCORE = 0

    MOVE_DIR = 0

    SNAKE_HEAD =* 15
    put 15

    SNAKE_LENGTH = 1

    APPLE_X = 3
    APPLE_Y = 3

    while GAME_RUNNING {
        set_pixel APPLE_X APPLE_Y true

        if [and [ctrl_bit 0] [not [eq? MOVE_DIR 2]]] {
            MOVE_DIR = 0
        }
        if [and [ctrl_bit 1] [not [eq? MOVE_DIR 3]]] {
            MOVE_DIR = 1
        }
        if [and [ctrl_bit 2] [not [eq? MOVE_DIR 0]]] {
            MOVE_DIR = 2
        }
        if [and [ctrl_bit 3] [not [eq? MOVE_DIR 1]]] {
            MOVE_DIR = 3
        }

        target_x = [drf SNAKE_HEAD]
        target_y = [drf [+* SNAKE_HEAD 1]]
        if [eq? MOVE_DIR 0] {
            target_x = [- target_x 1]
        }
        if [eq? MOVE_DIR 1] {
            target_y = [- target_y 1]
        }
        if [eq? MOVE_DIR 2] {
            target_x = [+ target_x 1]
        }
        if [eq? MOVE_DIR 3] {
            target_y = [+ target_y 1]
        }

        i = 0
        k = 0
        prev_x = target_x
        prev_y = target_y
        while [< k SNAKE_LENGTH] {
            if [> i 1] {
                if [and [eq? target_x prev_x] [eq? target_y prev_y]] {
                    GAME_RUNNING = false
                }
            }

            p_snake_coord_x = [+* SNAKE_HEAD i]
            p_snake_coord_y = [+* p_snake_coord_x 1]

            old_x = [drf p_snake_coord_x]
            old_y = [drf p_snake_coord_y]

            set p_snake_coord_x prev_x
            set p_snake_coord_y prev_y

            prev_x = old_x
            prev_y = old_y

            k = [+ k 1]
            i = [+ i 2]
        }

        set_pixel target_x target_y true

        if [or 
            [or [> target_x 31] [< target_x 0]] 
            [or [> target_y 31] [< target_y 0]]] {
            GAME_RUNNING = false
        }

        if [and [eq? target_x APPLE_X] [eq? target_y APPLE_Y]] {            
            SNAKE_LENGTH = [+ SNAKE_LENGTH 1]
            put prev_x
            put prev_y

            SCORE = [+ SCORE 1]
            print_num SCORE

            APPLE_X = [RAND]
            while [> APPLE_X 31] {
                APPLE_X = [- APPLE_X 31]
            }
            APPLE_Y = [RAND]
            while [> APPLE_Y 31] {
                APPLE_Y = [- APPLE_Y 31]
            }
        } else {
            set_pixel prev_x prev_y false
        }

        push_screen
    }
}