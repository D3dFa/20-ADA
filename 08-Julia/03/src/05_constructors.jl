# Слайд 5. Внешние и внутренние конструкторы.

struct Point
    x::Float64
    y::Float64
end

# Внешний конструктор, принимающий любые вещественные числа.
Point(x::Real, y::Real) = Point(Float64(x), Float64(y))

p = Point(1, 2)
println("Point(1, 2) = ", p)
println("typeof(p)   = ", typeof(p))

# Внутренний конструктор проверяет инвариант.
struct Positive
    value::Float64

    function Positive(x::Real)
        x > 0 || throw(ArgumentError("must be > 0"))
        new(Float64(x))
    end
end

println("Positive(2.5) = ", Positive(2.5))
try
    Positive(-1)
catch err
    println("Positive(-1) -> ", typeof(err), ": ", sprint(showerror, err))
end

# В Julia можно определять несколько внутренних конструкторов для одного типа.
