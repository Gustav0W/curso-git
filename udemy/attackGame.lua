math.randomseed(os.time())
keepPlaying = true

while keepPlaying do
    os.execute("cls")
    health = 100
    defense = 15

    for i=1, 5 do
        attack = math.random(10, 30)
        armorPenetration = attack - defense
        damage = math.max(0, armorPenetration)

        if damage >= 0 then
            health = health - damage
        end
        print(i .. " Ataque")
        print("Dano causado: " .. damage)
        print("Vida atual: " .. health)
        print("====================")
    end

    io.write("Tentar novamente ?(s/n): ")
    answer = io.read()

    if string.lower(answer) == 'n' then
        keepPlaying = false
    elseif string.lower(answer) == 's' then
        keepPlaying = true
    else
        io.write("Comando inválido, saindo do programa...")
        break
    end
end