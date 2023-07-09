-- print("hello world my name akira")
-- print(10/2)
-- print(10/3)

-- a=99;
-- print(a)

-- b=2;
-- print(b^3)

-- i_cnt=nil
-- print(i_cnt);

-- print(type(nil))
-- print(type(io.stdout))
-- print(type({}));

-- print(0);
-- print(true);


-- print(not 0); -- false
-- print(not 1); -- false

-- a = nil;
-- b = 2;
-- print(a);
-- print(b);

-- print(type(a));
-- print(type(b));
-- assert(type(a) == type(b), "type(a) == type(b)");

school = { 
    name = nil,
    id = nil, 
    "grade", 
    isHigh="no", 
    locale="seoul", 
    "gildong"
}

name = "akira"
id = 4;


print(school.name);
print(school.id);
print(school.locale);

school.name = name;
school.id = id;

print(school.name);
print(school.id);
print(school.locale);

print('-----')
print(school[0]);
print(school[1]);
print(school[2]);



school2 = { 
    "grade", 
    "gildong",
    "zzz"
}
print('-----')
print(school2[0]);
print(school2[1]);
print(school2[2]);