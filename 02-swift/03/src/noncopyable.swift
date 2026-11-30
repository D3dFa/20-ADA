// Некопируемые типы: ~Copyable
// Команда: swift -swift-version 6 code_3/noncopyable.swift

struct FileDescriptor: ~Copyable {
    let raw: Int32
    consuming func close() {
        print("закрываю дескриптор \(raw)")
    }
    deinit {
        print("deinit для \(raw)")
    }
}

func use() {
    let descriptor = FileDescriptor(raw: 42)
    descriptor.close()
}

use()
