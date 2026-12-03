import std/rdstdin

proc cut*(source: string) =
    var inst: int = 1
    var acc: int = 0
    while inst-1 < source.len:
        case source[inst-1]:
            of '+': acc += inst
            of '-': acc -= inst
            else: discard
        inst += 1
    echo acc

if isMainModule:
    while true:
        cut(readLineFromStdin("cut>"))