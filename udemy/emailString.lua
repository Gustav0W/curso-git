while true do
    os.execute("cls")

    io.write("Informe um email: ")
    email = io.read()
    print("=====================")
    emailTrim = string.gsub(email, " ", "")

    at = string.find(emailTrim, "@")

    if at == nil then
        print("Email invalido")

        io.write("Deseja fazer novamente ? (s/n): ")
        local answer = io.read()
        if string.lower(answer) == "n" then
            break
        end
    else
        print("Email valido!")
        formattedEmail = string.lower(emailTrim)

        print("Email formatado: " .. formattedEmail)

        print("\nNa posicao " .. at .. " voce encontra: " .. string.sub(formattedEmail, at, at))

        before = string.sub(formattedEmail, 1, at - 1)
        after = string.sub(formattedEmail, at + 1, #formattedEmail)

        print("\nUsuario: " .. before)
        print("Dominio: " .. after)

        print("=====================")

        io.write("Deseja fazer novamente ? (s/n): ")
        local answer = io.read()
        if string.lower(answer) == "n" then
            break
        end
    end
end
