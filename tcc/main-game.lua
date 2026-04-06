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

userBattleCamp = gridGenerator(userBattleCamp)
enemyBattleCamp = gridGenerator(enemyBattleCamp)

displayBattlefield(userBattleCamp, enemyBattleCamp)
