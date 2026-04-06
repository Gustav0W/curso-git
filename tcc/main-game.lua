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
        os.execute("cls")

        displayBattlefield(playerGrid, enemyGrid)
        io.write("Informe onde posicionar o barco: ")
        coordinate = io.read()

        local line = tonumber(string.sub(coordinate, 1, 1))
        local column = tonumber(string.sub(coordinate, 2, 2))

        for x, lineGrid in ipairs(playerGrid) do
            for y, columnGrid in ipairs(lineGrid) do
                if x == line and y == column then
                playerGrid[x][y] = "B"
                end
            end
        end

        os.execute("cls")

        displayBattlefield(playerGrid, enemyGrid)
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
    io.write("Hora de atacar Capitao! Mostre as coordenadas: ")
    local coordinate = io.read()

    local line = tonumber(string.sub(coordinate, 1, 1))
    local column = tonumber(string.sub(coordinate, 2, 2))

    for x, enemyLine in ipairs(enemyGrid) do
        for y, enemyColumn in ipairs(enemyLine) do
            if x == line and y == column and enemyGrid[x][y] == "." then
                enemyGrid[x][y] = "O"
                points = points + 1
            elseif x == line and y == column and enemyGrid[x][y] == "B" then
                enemyGrid[x][y] = "X"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
    return points
end

function enemyAttacksPlayer(playerGrid, enemyGrid, life)
    math.randomseed(os.time())

    local attackX = math.random(1, 5)
    local attackY = math.random(1, 5)

    for x, playerLine in ipairs(playerGrid) do
        for y, playerColumn in ipairs(playerLine) do
            if attackX == x and attackY == y and playerGrid[x][y] == "B" then
                playerGrid[x][y] = "X"
                life = life - 1
            elseif attackX == x and attackY == y and playerGrid[x][y] == "." then
                playerGrid[x][y] = "O"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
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
    playerLife = enemyAttacksPlayer(playerGrid, enemyGrid, playerLife)
end
