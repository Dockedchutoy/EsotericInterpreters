import std/random
import std/rdstdin
randomize()

proc asterisk*(source: string) =
    case source

    of "*":
        echo "Hello World!"
    of " * ":
        echo rand(2147483647)
    of "*+*":
        while true:
            discard
    else:
        echo "Unknown command"

if isMainModule:
    while true:
        asterisk(readLineFromStdin(" *>"))