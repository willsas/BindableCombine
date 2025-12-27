
import Combine

@resultBuilder
public struct CancellableBuilder {
    public static func buildBlock(_ cancellables: AnyCancellable...) -> [AnyCancellable] {
        cancellables
    }
}

public extension Set where Element == AnyCancellable {
    mutating func insert(@CancellableBuilder _ builder: () -> [AnyCancellable]) {
        builder().forEach { insert($0) }
    }
}
