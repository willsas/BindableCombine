
import Combine
import UIKit

@propertyWrapper
public final class ActionParam<Value> {
    private let subject = PassthroughSubject<Value, Never>()

    public var wrappedValue: (Value) -> Void {
        { value in self.subject.send(value) }
    }

    public var projectedValue: AnyPublisher<Value, Never> {
        subject
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    public init() {}
}
