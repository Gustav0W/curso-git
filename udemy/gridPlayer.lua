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

player = {
    name = "Cleber",
    posX = 2,
    posY = 2
}

io.read()

os.execute("cls")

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

io.write("Para onde deseja mover o jogador (x): ")
posX = tonumber(io.read())

io.write("Para onde deseja mover o jogador (y): ")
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

io.read()