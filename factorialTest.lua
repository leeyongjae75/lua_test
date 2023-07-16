input = 65
pStr = "5!="

# main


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





-- test 2 -- 
t1 = {1,2,3}
sum = 0
for i in pairs(t1) do
    sum = sum + i
end

print(sum)

--------------------------------------------------------------------------------

function Swap(...)
    -- for i, in arg do
    --     print(arg[1])
    -- end

    print(...)
    print(arg[1])
    print(arg.n)
end

t1 = {1,2,3}
Swap(t1)

Swap("a","b")


-- table: 0000000000df93f0
-- nil
-- nil
-- a	b
-- nil
-- nil

--------------------------------------------------------------------------------

function abc(val1,val2)
    print(val1)
    print(val2)
    print(arg.n) -- nil
end

abc(1,2,10)

--------------------------------------------------------------------------------
function GetTime()
    TimeStr  = " 몹시 흥분 "
    return TimeStr
end

print(GetTime())
--------------------------------------------------------------------------------

function WhereAreYouFrom()
    str1 = "허리도"
    str2 = "가늘군"
    str3 = "만지면"
    str4 = "부러지리"

    strTotal = string.format("%s %s %s %s", str1, str2, str3, str4 )

    return str1, str2, str3, str4, strTotal
end
print( WhereAreYouFrom() )
허리도	가늘군	만지면	부러지리	허리도 가늘군 만지면 부러지리
--------------------------------------------------------------------------------

function WhereAreYouFrom()
    str1 = "허리도"
    str2 = "가늘군"
    str3 = "만지면"
    str4 = "부러지리"
 
    strTotal = string.format("%s %s %s %s", str1, str2, str3, str4 )
 
    return str1, str2, str3, str4, strTotal
 end
 
 
 
 a,b,c,d,e = WhereAreYouFrom()
 
 print(a,b,c,d,e)
 허리도	가늘군	만지면	부러지리	허리도 가늘군 만지면 부러지리
--------------------------------------------------------------------------------


function Home()
    print("집입니다.. 아 오늘 하루 쉬고 싶당... 그래도 출근해야지..")
    return Company()
end


function Company()
   local NightDuty = 2
   print("회삽니다..  ")

   if NightDuty == 1 then
            return FullTimeMode()
   else
    return print("오늘은 야근이 아니네요")
   end
end

function FullTimeMode()
    print("오늘도 야 근 모드입니다... 집 에 가 서 와우하긴 다 틀렸습니다 ㅠ_ㅠ")
end

Home()
--------------------------------------------------------------------------------

0716
nice to meet you

222

in ver3