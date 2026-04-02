while true do
    os.execute("cls")

    matrix = {
        {".", ".", "."},
        {".", ".", "."},
        {".", ".", "."}
    }

    for x=1, #matrix do
        for y=1, #matrix[x] do
            io.write(matrix[x][y] .. " ")
        end
        print()
    end

    io.write("Insira o nome do jogador: ")
    playerName = io.read()

    player = {
        name = playerName,
        posX = 2,
        posY = 2
    }

    os.execute("cls")
    keepMoving = true

    for x=1, #matrix do
        for y=1, #matrix[x] do
            if x == 2 and y == 2 then
                io.write("P" .. " ")
            else
                io.write(matrix[x][y] .. " ")
            end
        end
        print()
    end

    while keepMoving == true do

        io.write("Para onde deseja mover ".. player.name .. " (x): ")
        posX = tonumber(io.read())

        io.write("Para onde deseja mover ".. player.name .. " (y): ")
        posY = tonumber(io.read())

        for x=1, #matrix do
            for y=1, #matrix[x] do
                if x == posX and y == posY then
                    io.write("P" .. " ")
                else
                    io.write(matrix[x][y] .. " ")
                end
            end
            print()
        end
        io.write("Deseja mover novamente ? (s/n): ")
        answer = string.lower(io.read())

        if (answer == "n") then
            keepMoving = false
        end
    end

    io.write("Comecar novamente ? (s/n): ")
        tryAgain = string.lower(io.read())

    if (tryAgain == "n") then
        break
    end
end