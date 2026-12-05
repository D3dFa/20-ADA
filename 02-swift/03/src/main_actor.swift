// @MainActor: изоляция в главном потоке
// Команда: swiftc -swift-version 6 -parse-as-library code_3/main_actor.swift -o .build/main_actor && ./.build/main_actor

@MainActor
final class ViewModel {
    var title: String = "Курс"
    func update() { title = "Обновлено" }
}

@main
struct Demo {
    static func main() async {
        let vm = ViewModel()
        await vm.update()
        print("заголовок: \(vm.title)")
    }
}
