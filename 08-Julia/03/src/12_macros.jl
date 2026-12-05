# Слайд 12. Простой макрос и развёртка синтаксиса.

macro sayhello(name)
    return :(println("Hello, ", $name))
end

@sayhello "Julia"

# Макрос не получает заранее вычисленные значения аргументов.
# Модифицированный Expr подставляется в место вызова макроса.
expanded = macroexpand(@__MODULE__, :(@sayhello "World"))
println("Macro expansion: ", expanded)

# Примеры встроенных макросов из предыдущих презентаций:
@assert 2 + 2 == 4
# @time, @threads, @async — другие стандартные макросы.
