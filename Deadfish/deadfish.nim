
proc deadfish*(source: string, halt: bool = false): int =
    var acc: int = 0
    for chr in source:
        if chr == 'i':
            acc += 1
        elif chr == 'd':
            acc -= 1
        elif chr == 's':
            acc *= acc
        elif chr == 'o':
            echo acc
        elif chr == 'h' and halt:
            return acc
        else:
            echo ""

        if acc == -1 or acc == 256:
            acc = 0
        
    return acc

if isMainModule:
    while true:
        discard deadfish(stdin.readLine())