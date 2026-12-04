{
    if false {
        print_num [- 2 1]
        write_char 'a'
    } else {
        print_num [+ 7 8]
        write_char 'H'
    }

    if true {
        write_char 'i'
    }

    if false {
        write_char 'b'
    } else {
        write_char '!'
        print_num [+ [+ 1 2] [- 4 3]]
    }
    push_chars
}