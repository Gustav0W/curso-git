os.execute("cls")

list = {2, 4, 5, 8, 10}

print("==================")
print("Primeiro valor: " .. list[1])
print("Ultimo valor: " .. list[5])
print("==================")

list[2] = 12
list[4] = 9
table.insert(list, 20)

print("Primeira Lista: ")
for i, value in pairs(list) do
    print(i .. ": " .. value)
end
print("==================")

newNumber = 33

table.insert(list, newNumber)

newNumber = 66

print("Segunda Lista: ")
for i, value in pairs(list) do
    print(i .. ": " .. value)
end
print("==================")