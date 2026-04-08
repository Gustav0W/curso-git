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

function placePlayerShips(playerGrid, enemyGrid)
    for i = 1, 5 do
        local isCoordinateValid = false
        local line, column

        while isCoordinateValid == false do
            os.execute("cls")

            displayBattlefield(playerGrid, enemyGrid)

            io.write("Enter boat coordinates (xy): ")
            local coordinate = io.read()

            line = tonumber(string.sub(coordinate, 1, 1))
            column = tonumber(string.sub(coordinate, 2, 2))

            if line == nil or column == nil or line <= 0 or line >= 6 or column <= 0 or column >= 6 then
                print("Invalid coordinates! (Enter two numbers from 1 to 5)")
                io.read()
            elseif playerGrid[line][column] == "B" then
                print("There is already a boat in this position!")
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

function placeEnemyShips(playerGrid, enemyGrid, enemyShipsCoordinates)
    math.randomseed(os.time())

    for i = 1, 5 do
        local isCoordinateValid = false

        while isCoordinateValid == false do

            local sortX = math.random(1, 5)
            local sortY = math.random(1, 5)

            for x, enemyLine in ipairs(enemyGrid) do
                for y, enemyColumn in ipairs(enemyGrid) do
                    if sortX == x and sortY == y and enemyGrid[x][y] == "." and enemyGrid[x][y] ~= "B" then
                            enemyGrid[x][y] = "B"
                        isCoordinateValid = true
                    end
                end
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
end

function playerAttacksEnemy(playerGrid, enemyGrid, points, misses)
    local column, line
    local isCoordinateValid = false
    local message = " "

    while isCoordinateValid == false do
        io.write("Time to strike Captain! Show the coordinates (x/y): ")
        local coordinate = io.read()

        line = tonumber(string.sub(coordinate, 1, 1))
        column = tonumber(string.sub(coordinate, 2, 2))

        if line == nil or column == nil or line <= 0 or line >= 6 or column <= 0 or column >= 6 then
            isCoordinateValid = false
            print("Invalid Coordinates, try again (Both numbers from 1 to 5)")
            io.read()
            os.execute("cls")
            displayBattlefield(playerGrid, enemyGrid)

        elseif enemyGrid[line][column] == "X" or enemyGrid[line][column] == "O" then
            print("You've already shot at this location! Choose another one, quick!")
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
                misses = misses + 1
                message = "\"You missed it!\" Faustao shouted"
            elseif x == line and y == column and enemyGrid[x][y] == "B" then
                enemyGrid[x][y] = "X"
                points = points + 1
                message = "You hit it! Well done"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
    print(message)

    return points, misses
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
                message = "You've been hit!"
            elseif attackX == x and attackY == y and playerGrid[x][y] == "." then
                playerGrid[x][y] = "O"
                message = "They missed! Hit them with everything you got!"
            end
        end
    end

    os.execute("cls")
    displayBattlefield(playerGrid, enemyGrid)
    print(message)
    return life
end

function keepPlayingFunction()
    io.write("Do you wanna keep playing ? (y/n): ")
    local answer = string.lower(io.read())

    if answer == "n" then
        return false
    end
    return true
end

local keepPlaying = true

while keepPlaying == true do
    local playerLife = 5
    local playerPoints = 0
    local missedAttacks = 0
    local playerGrid = gridGenerator()
    local enemyGrid = gridGenerator()

    placePlayerShips(playerGrid, enemyGrid)
    placeEnemyShips(playerGrid, enemyGrid)

    while playerPoints <= 5 or playerLife >= 0 do
        playerPoints, missedAttacks = playerAttacksEnemy(playerGrid, enemyGrid, playerPoints, missedAttacks)
        io.read()
        playerLife = enemyAttacksPlayer(playerGrid, enemyGrid, playerLife)
        print("Life: " .. playerLife .. " | Strikes: " .. playerPoints .. " | Misses: " .. missedAttacks)

        if playerPoints >= 5 then
            print("You won, you are so good at this game")
            break
        end
        if playerLife <= 0 then
            print("You lost, what a shame")
            break
        end
    end
    keepPlaying = keepPlayingFunction()
end