
import Combine
import UIKit

@propertyWrapper
public final class Action {
    private let subject = PassthroughSubject<Void, Never>()

    public var wrappedValue: () -> Void {
        { self.subject.send() }
    }

    public var projectedValue: AnyPublisher<Void, Never> {
        subject
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    public init() {}
}
