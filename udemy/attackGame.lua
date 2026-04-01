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

        health = health - damage

        if attack >= 20 then
            print(i .. " Ataque Critico!")
        elseif attack < 20 then
            print(i .. " Ataque")
        end
        print("Dano causado: " .. damage)
        print("Vida atual: " .. health)
        print("====================")

        if health <= 0 then
            print("Que pena, voce morreu. Tenta de novo!")
            break
        end
    end

    if health > 0 then
        print("Parabens, voce sobreviveu! Vida restante: " .. health)
    end

    io.write("Tentar novamente ?(s/n): ")
    answer = io.read()

    if string.lower(answer) == 'n' then
        keepPlaying = false
    elseif string.lower(answer) == 's' then
        keepPlaying = true
    else
        io.write("Comando invalido, saindo do programa...")
        break
    end
end