-- input = 5  0709

--0709
pStr = "5!="


while input > 0 do
    pStr = pStr..input
    
    if input > 1 then
        pStr = pStr .. "*"
        print(pStr)
    end

    input = input -1
end



-- print(pStr)




input = 5
for i = input, 1, -1 do
    print(i)
end


    
dirc = {"north", "w", "e", "s"}

for index in ipairs(dirc) do
    print("ipairs["..index.."]="..value)
end


exTable = {x=10, y=20};

print(exTable[1])




0716 nice to meet you