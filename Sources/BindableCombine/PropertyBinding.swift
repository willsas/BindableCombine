
import Combine
import UIKit

@propertyWrapper
public final class Property<Value>: ObservableObject {
    private let subject: CurrentValueSubject<Value, Never>

    public var wrappedValue: Value {
        get { subject.value }
        set { subject.send(newValue) }
    }

    public var projectedValue: AnyPublisher<Value, Never> {
        subject
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    public init(wrappedValue initialValue: Value) {
        subject = CurrentValueSubject<Value, Never>(initialValue)
    }
}
