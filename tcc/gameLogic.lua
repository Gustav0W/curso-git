local grid = require("curso-git.tcc.gridLogic")

local game = {}

function game.placePlayerShips(playerGrid, enemyGrid)
    for i = 1, 5 do
        local isCoordinateValid = false
        local line, column

        while isCoordinateValid == false do
            os.execute("cls")

            grid.displayBattlefield(playerGrid, enemyGrid)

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
        playerGrid[line][column] = "B"
    end
end

function game.placeEnemyShips(playerGrid, enemyGrid, enemyShipsCoordinates)
    math.randomseed(os.time())

    for i = 1, 5 do
        local isCoordinateValid = false

        while isCoordinateValid == false do

            local sortX = math.random(1, 5)
            local sortY = math.random(1, 5)

            if enemyGrid[sortX][sortY] == "." and enemyGrid[sortX][sortY] ~= "B" then
                enemyGrid[sortX][sortY] = "B"
                isCoordinateValid = true
            end
        end
    end

    os.execute("cls")
    grid.displayBattlefield(playerGrid, enemyGrid)
end

function game.playerAttacksEnemy(playerGrid, enemyGrid, points, misses)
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
            grid.displayBattlefield(playerGrid, enemyGrid)

        elseif enemyGrid[line][column] == "X" or enemyGrid[line][column] == "O" then
            print("You've already shot at this location! Choose another one, quick!")
            io.read()
            os.execute("cls")
            grid.displayBattlefield(playerGrid, enemyGrid)
        else
            isCoordinateValid = true
        end
    end

    if enemyGrid[line][column] == "." then
        enemyGrid[line][column] = "O"
        misses = misses + 1
        message = "\"You missed it!\" Faustao shouted"
    elseif enemyGrid[line][column] == "B" then
        enemyGrid[line][column] = "X"
        points = points + 1
        message = "You hit it! Well done"
    end

    os.execute("cls")
    grid.displayBattlefield(playerGrid, enemyGrid)
    print(message)

    return points, misses
end

function game.enemyAttacksPlayer(playerGrid, enemyGrid, life)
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

    if playerGrid[attackX][attackY] == "B" then
        playerGrid[attackX][attackY] = "X"
        life = life - 1
        message = "You've been hit!"
    elseif playerGrid[attackX][attackY] == "." then
        playerGrid[attackX][attackY] = "O"
        message = "They missed! Hit them with everything you got!"
    end

    os.execute("cls")
    grid.displayBattlefield(playerGrid, enemyGrid)
    print(message)
    return life
end

function game.keepPlayingFunction()
    io.write("Do you wanna keep playing ? (y/n): ")
    local answer = string.lower(io.read())

    if answer == "n" then
        return false
    end
    return true
end

function game.playGame()
    local keepPlaying = true

    while keepPlaying == true do
        local playerLife = 5
        local playerPoints = 0
        local missedAttacks = 0
        local playerGrid = grid.gridGenerator()
        local enemyGrid = grid.gridGenerator()

        game.placePlayerShips(playerGrid, enemyGrid)
        game.placeEnemyShips(playerGrid, enemyGrid)

        while playerPoints <= 5 or playerLife >= 0 do
            playerPoints, missedAttacks = game.playerAttacksEnemy(playerGrid, enemyGrid, playerPoints, missedAttacks)
            io.read()
            if playerPoints >= 5 then
                print("You won, you are so good at this game")
                break
            end
            if playerLife <= 0 then
                print("You lost, what a shame")
                break
            end
            playerLife = game.enemyAttacksPlayer(playerGrid, enemyGrid, playerLife)
        end
        print("LOGS: Life: " .. playerLife .. " | Strikes: " .. playerPoints .. " | Misses: " .. missedAttacks)
        keepPlaying = game.keepPlayingFunction()
    end
end

return game