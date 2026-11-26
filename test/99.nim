proc bottles* =
    for n in countdown(99,2):
        echo n, " bottles of beer on the wall,"
        echo n, " bottles of beer."
        echo "Take one down, pass it around,"
        echo n-1, " bottles of beer on the wall."
        echo ""
    echo "1 bottle of beer on the wall"
    echo "1 bottle of beer"
    echo "Take one down, pass it around,"
    echo "No more bottles of beer on the wall"

if isMainModule: bottles()