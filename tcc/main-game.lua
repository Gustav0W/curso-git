function gridGenerator(object)
    local object = {
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." }
    }
    return object
end

local function displayBattlefield(playerGrid, enemyGrid)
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

function placeShips(playerGrid, enemyGrid)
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

local playerGrid = gridGenerator(playerGrid)
local enemyGrid = gridGenerator(enemyGrid)

placeShips(playerGrid, enemyGrid)