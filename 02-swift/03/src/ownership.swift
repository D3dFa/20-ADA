// Передача владения: borrowing и consuming
// Команда: swift -swift-version 6 code_3/ownership.swift

struct Token {
    let id: Int
}

func inspect(borrowing token: Token) {
    print("читаю: \(token.id)")
}

func take(consuming token: Token) {
    print("забираю: \(token.id)")
}

let token = Token(id: 1)
inspect(borrowing: token)
take(consuming: token)
print("после потребления: \(token.id)")
