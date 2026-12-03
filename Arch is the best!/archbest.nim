import std/rdstdin

proc archbest*(source: string) =
    echo "Arch is the best!"

if isMainModule:
    while true:
        archbest(readLineFromStdin(" arch>"))