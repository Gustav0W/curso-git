function gridGenerator()
    local object = {
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." }
    }
    return object
end

function displayBattlefield(playerGrid, enemyGrid)
    print("|===========================================|")
    print("|        JOGADOR      |       INIMIGO       |")
    print("|===========================================|")
    print("|       1 2 3 4 5     |      1 2 3 4 5      |")

    for x, playerLine in ipairs(playerGrid) do
        local playerText = x .. " | "
        local enemyText = x .. " | "

        for y, columnUserValue in ipairs(playerLine) do
            playerText = playerText .. columnUserValue .. " "
        end

        local enemyLine = enemyGrid[x]
        for y, columnEnemyValue in ipairs(enemyLine) do
            enemyText = enemyText .. columnEnemyValue .. " "
        end

        print("|   " .. playerText .. "    |  " .. enemyText .. "     |")
    end
    print("|===========================================|")
end

function placePlayerShips(playerGrid, enemyGrid)
    for i = 1, 5 do
        local isCoordinateValid = false
        local line, column

        while isCoordinateValid == false do
            os.execute("cls")

            displayBattlefield(playerGrid, enemyGrid)

            io.write("Informe onde posicionar o barco (xy): ")
            local coordinate = io.read()

            line = tonumber(string.sub(coordinate, 1, 1))
            column = tonumber(string.sub(coordinate, 2, 2))

            if line == nil or column == nil or line <= 0 or line >= 6 or column <= 0 or column >= 6 then
                print("Coordenadas invalidas! (ambos numeros de 1 a 5)")
                io.read()
            elseif playerGrid[line][column] == "B" then
                print("Ja existe um barco nessa posicao!")
                io.read()
            else
                isCoordinateValid = true
            end
        end

        for x, lineGrid in ipairs(playerGrid) do
            for y, columnGrid in ipairs(lineGrid) do
                if x == line and y == column then
                    playerGrid[x][y] = "B"
                end
            end
        end
    end
end

function placeEnemyShips(playerGrid, enemyGrid, showEnemyShips)
    math.randomseed(os.time())

    for i = 1, 5 do
        local sortX = math.random(1, 5)
        local sortY = math.random(1, 5)

        if showEnemyShips == true then
            for x, enemyLine in ipairs(enemyGrid) do
                for y, enemyColumn in ipairs(enemyGrid) do
                    if sortX == x and sortY == y and enemyGrid[x][y] == "." then
                        enemyGrid[x][y] = "B"
                    end
                end
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
end

function playerAttacksEnemy(playerGrid, enemyGrid, points)
    local column, line
    local isCoordinateValid = false
    local message = " "

    while isCoordinateValid == false do
        io.write("Hora de atacar Capitao! Mostre as coordenadas (x/y): ")
        local coordinate = io.read()

        line = tonumber(string.sub(coordinate, 1, 1))
        column = tonumber(string.sub(coordinate, 2, 2))

        if line == nil or column == nil or line <= 0 or line >= 6 or column <= 0 or column >= 6 then
            isCoordinateValid = false
            print("Coordenadas Invalidas, tente novamente (ambos numeros de 1 a 5)")
            io.read()
            os.execute("cls")
            displayBattlefield(playerGrid, enemyGrid)
        else
            isCoordinateValid = true
        end
    end

    for x, enemyLine in ipairs(enemyGrid) do
        for y, enemyColumn in ipairs(enemyLine) do
            if x == line and y == column and enemyGrid[x][y] == "." then
                enemyGrid[x][y] = "O"
                message = "Errouuuu tome do Faustao"
            elseif x == line and y == column and enemyGrid[x][y] == "B" then
                enemyGrid[x][y] = "X"
                points = points + 1
                message = "Acertouuu, boa!"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
    print(message)

    return points
end

function enemyAttacksPlayer(playerGrid, enemyGrid, life)
    math.randomseed(os.time())
    local attackX, attackY
    local isTargetValid = false
    local message = ""

    while isTargetValid == false do
        attackX = math.random(1, 5)
        attackY = math.random(1, 5)

        if playerGrid[attackX][attackY] ~= "X" and playerGrid[attackX][attackY] ~= "O" then
            isTargetValid = true
        end
    end

    for x, playerLine in ipairs(playerGrid) do
        for y, playerColumn in ipairs(playerLine) do
            if attackX == x and attackY == y and playerGrid[x][y] == "B" then
                playerGrid[x][y] = "X"
                life = life - 1
                message = "Voce foi atingido!"
            elseif attackX == x and attackY == y and playerGrid[x][y] == "." then
                playerGrid[x][y] = "O"
                message = "Eles erraram! Acerte eles com tudo!"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
    print(message)
    return life
end

local playerLife = 5
local playerPoints = 0
local playerGrid = gridGenerator()
local enemyGrid = gridGenerator()

local showEnemyShips = true

placePlayerShips(playerGrid, enemyGrid)
placeEnemyShips(playerGrid, enemyGrid, showEnemyShips)

while true do
    playerPoints = playerAttacksEnemy(playerGrid, enemyGrid, playerPoints)
    io.read()
    playerLife = enemyAttacksPlayer(playerGrid, enemyGrid, playerLife)
    io.read()

    if playerPoints >= 5 then
        print("Você ganhou ebaaaa")
    end
    if playerLife <= 0 then
        print("Você perdeu que tristeza")
    end
end
