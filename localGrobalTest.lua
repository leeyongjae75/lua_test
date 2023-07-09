function chk_local(foo)
    local bar = foo *42
    return bar;
end


function chk_global(foo)
    bar = foo * 42;
    return bar;
end

bar = 20;
i = chk_local(bar);
print(bar, i);

j = chk_global(bar);
print(bar, j);


