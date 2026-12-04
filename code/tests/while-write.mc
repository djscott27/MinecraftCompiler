{
    i = 0
    while [not [eq? i 5]] {
        i = [+ i 1]
        if [eq? i 1] {
            write_char 'H'
        }
        if [eq? i 2] {
            write_char 'e'
        }
        if [eq? i 3] {
            write_char 'l'
        }
        if [eq? i 4] {
            write_char 'l'
        }
        if [eq? i 5] {
            write_char 'o'
        }
    }
    push_chars
}