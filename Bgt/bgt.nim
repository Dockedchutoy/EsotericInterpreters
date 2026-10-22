import std/rdstdin

proc bgt*(source: string) =
    var pos: int = 0
    while pos < source.len:
        case source[pos]
        of 'P':     # Print
            pos += 1
            stdout.write($source[pos])

        of 'K':     # Cat
            echo stdin.readLine()

        of 'L':     # 99
            for n in countdown(99,2):
                echo n, " bottles of beer on the wall,"
                echo n, " bottles of beer."
                echo "Take one down, pass it around,"
                echo n-1, " bottles of beer on the wall."
                echo ""
            echo "1 bottle of beer on the wall"
            echo "1 bottle of beer"
            echo "Take one down, pass it around,"
            echo "No more bottles of beer on the wall."

        of 'J':     # FizzBuzz
            for i in countup(1, 100):
                if i mod 3 == 0 and i mod 5 == 0: echo "FizzBuzz"
                elif i mod 3 == 0: echo "Fizz"
                elif i mod 5 == 0: echo "Buzz"
                else: echo i

        of 'Z':     # Truth machine
            let input: string = stdin.readLine()
            if input == "0":
                echo 0
            else:
                while true: echo input 

        else:       # Unexpected character
            echo "Unknown character"
            break
            
        pos += 1

if isMainModule:
    while true:
        var source: string = readLineFromStdin(" >")
        if source == "": break
        bgt(source)