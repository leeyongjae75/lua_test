function lenTable(table)
    if type(table) == "table" then
        local count = 0

        for t in pairs(table) do
            count = count + 1
        end

        return count
    else
        print("argument must table")
    end

end


-- local a = {1,2,3,4,5,6,7,8,9,10}
-- local b = {sx={135,205,270,335,405}, sy={625,690,755}}

-- print ("a:"..lenTable(a))
-- print ("b:"..lenTable(b))
-- print ("b.sx:"..lenTable(b.sx))
-- print ("b.sy:"..lenTable(b.sy))

-- print ("a:"..#a)
-- print ("a:"..#b) -- 0 (key를 가지는 딕셔너리 형태의 테이블)
-- print ("a:"..#b.sx)
-- print ("a:"..#b.sy)



-- for 이용함수로 테이블내 아이템 개수를 알수있다.

-- 또는 테이블변수앞에 #을 사용하여 테이블내 아이템 개수를 알수있다.
-- 하지만 이경우 key를 가지는 딕셔너리 형태의 테이블인 경우는 개수가 카운트되지 않습니다.



-- Table은 배열, 딕셔너리, 클래스 등 자료구조 표현 가능
-- Array :: 같은 종류의 데이터가 순차적으로 저장.
-- 테이블을 통해 배열 구현할 수 있습. 
-- 그리고 같은 종류가 아닌 다른 종류의 데이터로 보관할 수도 있습니다.


-- local table1 = {}
-- local table2 = { 1, 2, 3, 4, 5 }
-- local table3 = { 1, 3.14, true, "ABC" }

-- table1 변수처럼 중괄호 기호를 이용해 테이블을 선언할 수 있다. 
-- 그리고 이 중괄호 안에 들어가는 데이터를 요소Element라고 부릅니다.
-- 테이블은 아무런 요소가 존재하지 않는 빈 테이블과 
-- table2, table3 변수처럼 요소 값을 넣어 사용할 수 있습니다. 


-- local table = { 1, 2, "A", "B", true, false }

-- print(table[1])
-- print(table[2])
-- print(table[3])
-- print(table[4])
-- print(table[5])
-- print(table[6])


-- 1
-- 2
-- A
-- B
-- true
-- false
-- 테이블명[인덱스 넘버[ 형식으로 접근할 수 있습니다. 
-- 인덱스 넘버는 1부터 시작하며 이를 One Based Index라고 합니다.


-- local table = { 1, 2, "A", "B", true, false }

-- print(#table)

-- 테이블에 있는 요소 접근시, 테이블 총 길이를 넘어서는 값을 사용하면 nil 값 반환.
-- 테이블은 끝을 nil로 판단하기 때문에 테이블 요소 끝에 nil 요소가 있을 경우 
-- 길이 연산자가 제대로 테이블 수를 파악하지 못합니다. 
-- 그래서 끝을 의미하는 값을 따로 추가하거나 
-- 테이블의 실제 길이를 다른 변수에 할당하여 사용해야 합니다.



-- local table = { "Hello", ",", " ", "Lua", "!" }
    
-- -- Change the value
-- table[4] = "World"

-- print(table[1]..table[2]..table[3]..table[4]..table[5])

-- table[6] = "#";

-- print(table[1]..table[2]..table[3]..table[4]..table[5]..table[6])






local a = {1, 3, 5, 8, 10}

print(#a)


-- Dictionary는 Key와 Value을 한 쌍으로 가지는 자료구조. 

-- local Dict1 = { APPLE="사과", BANANA="바나나", CHOCOLATE="초콜릿" }
local Dict1 = { APPLE="apple",2,3 }

print(#Dict1)

local Dict2 = { ["aa"]="APPLE", ["bb"]="BANANA", ["cc"]="CHOCOLATE" }

-- Dict1
print(Dict1["APPLE"])
print(Dict1["BANANA"])
print(Dict1["CHOCOLATE"])
print(#Dict1)

print(Dict1[APPLE]) -- nil
print()

-- Dict2
print(Dict2["aa"])
print(Dict2["bb"])
print(Dict2["cc"])

-- 사과
-- 바나나
-- 초콜릿

-- APPLE
-- BANANA
-- CHOCOLATE




-- 딕셔너리를 사용하는 방법은 배열과 차이가 있습니다. 
-- 딕셔너리에서 키와 값 쌍을 추가할 때 
-- 키의 이름이 영문자인 경우 대괄호를 생략할 수 있습니다.







-----------------------------------------

Table의 크기?
테이블에 항목이 몇 개나 있는지 알고 싶을 때가 있다.
이 때 사용하게 되는 연산자는 #
 

a = {1, 3, 5, 8, 10}
print(#a) --> 5

 

그런데 문제가 있습니다.
아래와 같은 경우는 어떻게 되는 걸까요?
 

a = {}
a[10000] = 1

print(#a) -- ???


답부터 이야기하자면, 0입니다.

#은 1부터 시작하여 nil나올 때까지의 수를 세어 나가게 되는데, 1번부터 nil이기 때문에 0입니다.

 

이 때 table.maxn(a)를 해 주면 10000을 얻을 수 있기는 합니다만, 이것도 원하는 결과는 아닐 것입니다.

 

그럼 어떻게 해야할까요?

 

그런데 왜 크기가 필요한가?
제 개인적인 생각으로는, table 내에 size라는 변수를 두어서 항목이 추가될 때마다 하나씩 추가해 나가는 방법이 있을 것입니다.

AddToTable 정도의 함수를 각 table에 만들어서요.

 

그런데 생각을 해 봅시다. Table의 크기가 왜 필요하죠?

 

사실 생각을 해 보면, table의 크기는 table을 순회하기 위해서 필요한 것인데, table을 순회하는 방법이 Lua에는 존재합니다. 아래 처럼요.

for k, v in pairs(t) do

    -- 뭔가 열심히 하기

end

따라서 생각해 볼 때, 그다지 Size라는 것이 중요하지 않습니다.

생각해 보면 table의 size라는 것이 Lua에서는 중요하지 않습니다. 그냥 size 없이 순회가 가능하니까요.


