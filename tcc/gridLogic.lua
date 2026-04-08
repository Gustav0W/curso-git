local grid = {}

function grid.gridGenerator()
    local object = {
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." },
        { ".", ".", ".", ".", "." }
    }
    return object
end

function grid.displayBattlefield(playerGrid, enemyGrid)
    local showEnemyShips = true

    print("|==========================================|")
    print("|        PLAYER      |        ENEMY        |")
    print("|==========================================|")
    print("|       1 2 3 4 5    |      1 2 3 4 5      |")

    for x, playerLine in ipairs(playerGrid) do
        local playerText = x .. " | "
        local enemyText = x .. " | "

        for y, columnUserValue in ipairs(playerLine) do
            playerText = playerText .. columnUserValue .. " "
        end


        local enemyLine = enemyGrid[x]
        for y, columnEnemyValue in ipairs(enemyLine) do

            local realText = columnEnemyValue

            if columnEnemyValue == "B" and showEnemyShips == false then
                realText = "."
            end
                enemyText = enemyText .. realText .. " "
        end

        print("|   " .. playerText .. "   |  " .. enemyText .. "     |")
    end
    print("|==========================================|")
end

return grid