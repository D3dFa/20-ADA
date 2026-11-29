// Property wrappers: инкапсуляция логики свойства
// Команда: swift -swift-version 6 code_3/property_wrappers.swift

@propertyWrapper
struct Clamped {
    var value: Int
    let range: ClosedRange<Int>
    var wrappedValue: Int {
        get { value }
        set {
            value = min(max(newValue, range.lowerBound), range.upperBound)
        }
    }
}

struct Settings {
    @Clamped var volume: Int
    init(volume: Int) {
        self._volume = Clamped(value: volume, range: 0...100)
    }
}

var settings = Settings(volume: 150)
print("громкость: \(settings.volume)")
settings.volume = -10
print("после изменения: \(settings.volume)")
