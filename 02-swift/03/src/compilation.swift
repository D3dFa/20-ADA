// Демонстрация компиляции: SIL и LLVM
// Команда: swift -swift-version 6 code_3/compilation.swift
// Дополнительно: swiftc -emit-sil code_3/compilation.swift

func square(_ x: Int) -> Int {
    x * x
}

let value = square(7)
print("квадрат: \(value)")
