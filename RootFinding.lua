local function err_constructor(tab, loc, expected, got)
   tab.append({location = loc, 
               expected = expected, 
               got = got})
end

local function bisection_method(f, a, b, er, it)
    local type_err, value_err = {}, {}

    -- Variable assertion
    if type(f) ~= "function" then 
        err_constructor(type_err, "function", "function", type(f)) 
    end
    
    if type(a) ~= "number" then 
        err_constructor(type_err, "a", "number", type(f))
    end

    if type(b) ~= "number" then 
        err_constructor(type_err, "b", "number", type(f))
    end

    if type(er) ~= "number" then 
        err_constructor(type_err, "acceptable_er", "number", type(f))
    end

    if type(it) ~= "number" then 
        err_constructor(type_err, "max_iteration", "number", type(f))
    end

    if #type_err == 0 then
        return false, type_err
    end

    local f_root = {}
    local a = a
    local b = b

    --verify the bounds and swap them if a > b
    if a > b then 
        local temp = a
        a = b 
        b = a
    end

    -- Check the defined bounds contain a root
    if f(a) * f(b) > 0 then
        return false, {f_root = nil}
    end

end

local function f(x)
    return math.sin(5 * x) - math.cos(3 * x)
end

print(f(4))