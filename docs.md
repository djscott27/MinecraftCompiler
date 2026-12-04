# Language Reference

A program is one `{ ... }` block of statements.

```
{
    write_char 'H'
    write_char 'i'
    push_chars
}
```

---

## 1. I/O Statements

### `print_num`
Shows an integer on the number display.

```
print_num 42
print_num [+ x 1]
```

### `write_char`
Adds a character to the character buffer. Nothing appears on screen until the buffer is pushed.

```
write_char 'A'
write_char c
```

Supported characters: `A`–`Z`, `a`–`z` (displayed as uppercase), space, `.`, `!` and `?`.

### `push_chars`
Sends the character buffer to the character display.

```
write_char 'o'
write_char 'k'
push_chars
```

### `clear_chars`
Clears the character buffer. The buffer is also cleared automatically when the program starts.

```
clear_chars
```

### `set_pixel`
Turns one pixel of the screen buffer on or off. Nothing appears on screen until the buffer is pushed. Takes three expressions: the x coordinate, the y coordinate, and a value. The screen is 32x32, so coordinates go from 0 to 31. The pixel is turned off when the value is `false` and turned on for any other value.

```
set_pixel 3 4 true
set_pixel x [+ y 1] on
set_pixel 0 0 false
```

### `push_screen`
Sends the screen buffer to the screen. The buffer is not cleared, so later `set_pixel` statements add to the current picture.

```
set_pixel 1 1 true
set_pixel 2 2 true
push_screen
```

### `clear_screen`
Clears the screen buffer.

```
clear_screen
```

### Controller input
`[ctrl_bit n]` is an expression, not a statement. It reads the controller each time it runs and returns `true` if button `n` is pressed, otherwise `false`. `n` must be an integer from 0 to 7.

| `n` | Button |
|---|---|
| 7 | Start |
| 6 | Select |
| 5 | A |
| 4 | B |
| 3 | Up |
| 2 | Right |
| 1 | Down |
| 0 | Left |

```
if [ctrl_bit 3] {
    y = [- y 1]
}
while [not [ctrl_bit 7]] {
    print_num 0
}
```

### Random numbers
`[RAND]` is an expression, not a statement. It takes no operands and returns a new random integer from 0 to 127 each time it runs.

```
x = [RAND]
print_num [RAND]
```

---

## 2. Other Statements

### Assignment
The first assignment to a name creates the variable. Later assignments overwrite it.

```
x = 3
x = [+ x 1]
done = false
c = 'z'
```

A variable created inside a `{ }` block is removed when that block ends. Assigning to an outer variable inside a block updates the outer variable.

```
x = 1
if true {
    y = 2
    x = [+ x y]
}
print_num x
```

After the `if` block, `y` no longer exists and `x` is 3.

There is no limit on how many variables can be in scope. The 16 most recently created variables that are still in scope take one instruction to read or write. Older ones take three. Inside the second operand of an operation, when that operand contains another two-operand operation, the fast window is 15 variables instead of 16.

### Pointer Assignment
Stores the value on the heap and assigns the variable a pointer to it. Read the value back with `drf`.

```
p =* 2
print_num [drf p]
```

### `put`
Stores the value of an expression on the heap at the current heap position, then moves the heap position forward by one. Unlike pointer assignment, no variable is created and no pointer is returned. `put` and pointer assignment share the same heap, so values are stored in the order these statements run.

```
p =* 1
put 2
put [+ 1 2]
```

Here `p` points to `1`, and `2` and `3` are stored in the next two heap slots.

**Note**: Pointer addresses are seperated by `2k`. In the example above: `[drf [+ p 2]]` returns `2` and `[drf [+ p 4]]` returns `3`. This is due to my type system. I'm a bit too lazy to do anything about this since it's possible to work with it. 

### `set`
Overwrites the value that a pointer points to. Takes a pointer, then the new value.

```
p =* 1
set p [+ 2 3]
print_num [drf p]
```

Here `p` now points to `5`.

### Control Flow
### `if`
```
if [eq? x 3] {
    print_num x
}
```

### `if` / `else`
```
if done {
    write_char 'y'
} else {
    write_char 'n'
}
```

### `while`
```
i = 0
while [not [eq? i 5]] {
    print_num i
    i = [+ i 1]
}
```

A condition counts as false only when it is `false`. Every other value counts as true.

---

## 3. Expressions and Operators

### Literals and variables
| Kind | Example |
|---|---|
| integer (unsigned) | `7` |
| boolean | `true`, `false` |
| character | `'a'` |
| variable | `x` |

### Operators
Every operation goes in square brackets, with the operator written first. Operations can be nested.

| Operator | Example | Result |
|---|---|---|
| `+` | `[+ a b]` | integer sum |
| `-` | `[- a b]` | integer difference |
| `eq?` | `[eq? a b]` | `true` if `a` and `b` are equal |
| `<` | `[< a b]` | `true` if integer `a` is less than `b` |
| `>` | `[> a b]` | `true` if integer `a` is greater than `b` |
| `and` | `[and a b]` | `b` if `a` is truthy, otherwise `a` |
| `or` | `[or a b]` | `b` if `a` is `false`, otherwise `a` |
| `not` | `[not a]` | `true` if `a` is `false`, otherwise `false` |
| `drf` | `[drf p]` | the value that pointer `p` points to |
| `ctrl_bit` | `[ctrl_bit n]` | `true` if controller button `n` is pressed, otherwise `false` (see [Controller input](#controller-input)) |
| `RAND` | `[RAND]` | random integer from 0 to 127 (see [Random numbers](#random-numbers)) |

```
print_num [+ [+ 1 2] [- 4 3]]
if [and [eq? x 1] [not done]] { ... }
```
