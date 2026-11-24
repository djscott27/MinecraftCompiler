{
    x = 3
    if (eq? x (+ 2 1)) {
        print_num x
    } else {
        print_num 0
    }

    pointer_val =* 2
    print_num (drf pointer_val)
    pval2 =* 'y'
    write_char (drf pval2)
    push_chars
    pval3 = 'x'
    write_char (drf pval3)
}