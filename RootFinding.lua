local function err_constructor(tab, loc, expected, got)
   tab:append({location = loc, 
               expected = expected, 
               got = got})
end

local function bisection_method(f, a, b, er, it)
    local type_err, value_err = {}, {}

    print("starting varriable assertion")
    -- Variable assertion
    if type(f) ~= "function" then 
        err_constructor(type_err, "function", "function", type(f)) 
        print("type error in function")
    end
    
    if type(a) ~= "number" then 
        err_constructor(type_err, "a", "number", type(f))
        print("type error in bound a")
    end

    if type(b) ~= "number" then 
        err_constructor(type_err, "b", "number", type(f))
        print("type error in bound b")
    end

    if type(er) ~= "number" then 
        err_constructor(type_err, "acceptable_er", "number", type(f))
        print("type error in error parameter")
    end

    if type(it) ~= "number" then 
        err_constructor(type_err, "max_iteration", "number", type(f))
        print("type error in iteration parameter")
    end

    print("finishing varriable assertion")
    if #type_err > 0 then
        return false, type_err
    end

    local f_root = {}
    local a = a
    local b = b

    print("verrifying bounds")
    --verify the bounds and swap them if a > b
    if a > b then 
        local temp = a
        a = b 
        b = a
    end

    print("checking bounds for root")
    -- Check that the defined bounds contain a root
    if f(a) * f(b) > 0 then
        print("no root between "..a.." and "..b)
        return false, {f_root = nil}
    end

    print("checking bounds not located on root")
    --check that one of the bounds is not the root
    if f(a) == 0 then
        return true, {x_root = {a}, f_root = {f(a)}}
    elseif f(b) == 0 then
        return true, {x_root = {b}, f_root = {f(b)}}
    end    

    print("beginning iteration")
    --iteration variable definitions
    local er_calc = 1
    local i = 0

    while (i < it) and (er_calc > er) do
        print("======== iteration = "..i.." ========")
        
        local Xi = (a + b) / 2
        
        print("| Xi    : "..Xi.."\n| A     : "..a.."\n| B     : "..b.."\n| f(Xi) : "..f(Xi).."\n| f(a)  : "..f(a).."\n| f(b)  : "..f(b))
       
        --finish and exit returning the root to the program
        if f(Xi) == 0 then
            return true, {x_root = {Xi}, f_root = {f(Xi)}}
        end

        --compare Xi to a and trade bounds if the root is between Xi and a  
        if (f(Xi) * f(a)) < 0 then
            b = Xi
        end

        if (f(Xi) * f(b)) < 0 then
            a = Xi
        end

        print("| error : "..er_calc)
        er_calc = math.abs(((a + b) / 2 - Xi) / Xi)
        i = i + 1

        if er_calc < er then
            return true, {f_root = f(Xi), location = Xi, er = er_calc}     
        end
    end
end

local function false_position_method(f, a, b, er, it)
    local type_err, value_err = {}, {}

    print("starting varriable assertion")
    -- Variable assertion
    if type(f) ~= "function" then 
        err_constructor(type_err, "function", "function", type(f)) 
        print("type error in function")
    end
    
    if type(a) ~= "number" then 
        err_constructor(type_err, "a", "number", type(f))
        print("type error in bound a")
    end

    if type(b) ~= "number" then 
        err_constructor(type_err, "b", "number", type(f))
        print("type error in bound b")
    end

    if type(er) ~= "number" then 
        err_constructor(type_err, "acceptable_er", "number", type(f))
        print("type error in error parameter")
    end

    if type(it) ~= "number" then 
        err_constructor(type_err, "max_iteration", "number", type(f))
        print("type error in iteration parameter")
    end

    print("finishing varriable assertion")
    if #type_err > 0 then
        return false, type_err
    end

    local f_root = {}
    local a = a
    local b = b

    print("verrifying bounds")
    --verify the bounds and swap them if a > b
    if a > b then 
        local temp = a
        a = b 
        b = a
    end

    print("checking bounds for root")
    -- Check that the defined bounds contain a root
    if f(a) * f(b) > 0 then
        print("no root between "..a.." and "..b)
        return false, {f_root = nil}
    end

    print("checking bounds not located on root")
    --check that one of the bounds is not the root
    if f(a) == 0 then
        return true, {x_root = {a}, f_root = {f(a)}}
    elseif f(b) == 0 then
        return true, {x_root = {b}, f_root = {f(b)}}
    end    

    print("beginning iteration")
    --iteration variable definitions
    local er_calc = 1
    local i = 0

    while (i < it) and (er_calc > er) do
        print("======== iteration = "..i.." ========")
        
        local Xi = (a * f(b) + b * f(a)) / f(b) - f(a)
        
        print("| Xi    : "..Xi.."\n| A     : "..a.."\n| B     : "..b.."\n| f(Xi) : "..f(Xi).."\n| f(a)  : "..f(a).."\n| f(b)  : "..f(b))
       
        --finish and exit returning the root to the program
        if f(Xi) == 0 then
            return true, {x_root = {Xi}, f_root = {f(Xi)}}
        end

        --compare Xi to a and trade bounds if the root is between Xi and a  
        if (f(Xi) * f(a)) < 0 then
            b = Xi
        end

        if (f(Xi) * f(b)) < 0 then
            a = Xi
        end

        print("| error : "..er_calc)
        er_calc = math.abs(((a * f(b) + b * f(a)) / f(b) - f(a) - Xi) / Xi)
        i = i + 1

        if er_calc < er then
            return true, {f_root = f(Xi), location = Xi, er = er_calc}     
        end
    end
end


local function f(x)
    return (1/x) * math.sin(1/x)
end

local function f_o(x)
    return math.min(math.max(15*(math.log(512/x) + 1),1),512) + 1
end

local a = 0.25
local b = 0.35

local found, err_or_root = false_position_method(function(x) return f(x) end, a, b, 0.0001, 100)
print(textutils.serialise(err_or_root))
print(1/f_o(1000) * 20)