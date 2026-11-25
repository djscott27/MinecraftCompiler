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
print_num (+ x 1)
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

---

## 2. Other Statements

### Assignment
The first assignment to a name creates the variable. Later assignments overwrite it.

```
x = 3
x = (+ x 1)
done = false
c = 'z'
```

A variable created inside a `{ }` block is removed when that block ends. Assigning to an outer variable inside a block updates the outer variable.

```
x = 1
if true {
    y = 2
    x = (+ x y)
}
print_num x
```

After the `if` block, `y` no longer exists and `x` is 3.

Only the 8 most recently created variables that are still in scope can be used. Using an older one is a compile error. Inside the second operand of an operation, when that operand contains another two-operand operation, only 7 can be used.

### Pointer Assignment
Stores the value on the heap and assigns the variable a pointer to it. Read the value back with `drf`.

```
p =* 2
print_num (drf p)
```

### `if`
```
if (eq? x 3) {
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
while (not (eq? i 5)) {
    print_num i
    i = (+ i 1)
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
Every operation goes in parentheses, with the operator written first. Operations can be nested.

| Operator | Example | Result |
|---|---|---|
| `+` | `(+ a b)` | integer sum |
| `-` | `(- a b)` | integer difference |
| `eq?` | `(eq? a b)` | `true` if `a` and `b` are equal |
| `and` | `(and a b)` | `b` if `a` is truthy, otherwise `a` |
| `or` | `(or a b)` | `b` if `a` is `false`, otherwise `a` |
| `not` | `(not a)` | `true` if `a` is `false`, otherwise `false` |
| `drf` | `(drf p)` | the value that pointer `p` points to |

```
print_num (+ (+ 1 2) (- 4 3))
if (and (eq? x 1) (not done)) { ... }
```
