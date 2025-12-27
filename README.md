# BindableCombine

Lightweight binding property wrapper built on Combine.

BindableCombine focused property wrappers to help you build MVVM‑style bindings in UIKit (or any Combine‑enabled context):

- `@Property`: A state holder that publishes changes on the main thread via `AnyPublisher<Value, Never>`.
- `@Action`: A void‑emitting trigger you can call like a function and observe as a publisher, also delivered on the main thread.
- `@ActionParam`: A parameterized value, you can call like a function and observe as a publisher, also delivered on the main thread.

These wrappers give you a simple way to connect ViewModels and ViewControllers without re‑inventing a binding layer.

## Features

- Minimal API surface (two property wrappers)
- Combine under the hood (`CurrentValueSubject` and `PassthroughSubject`)
- Main‑thread delivery (`receive(on: DispatchQueue.main)`) baked in
- Works great for UIKit MVVM binding
- Cancellable builder helper

## Example 
```swift

class YourViewModel {
    @Property var count = 0
    @Action var onComplete: () -> Void
    @ActionParam var onError: (String) -> Void
    
    ...
}

class YourViewController: UIViewController {

    let viewModel = YourViewModel()
    var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cancellables.insert {
            viewModel.$count.sink { count in
                print("Count: \(count)") // got 0 (initial value) then on changed
            }
            viewModel.$onComplete.sink {
                print("on complete") // on demand, only when triggered
            }
            viewModel.$onError.sink { error in
                print("error: \(error)") // on demand, only when triggered
            }
        }
    }
}

```

## Requirements

- iOS 15.0+
- Swift 5.10+ (Swift tools 6.2 as configured)
- Xcode 16 or newer recommended

## Installation

### Swift Package Manager (SPM)

- In Xcode: File → Add Packages…
- Enter the repository URL (your repo URL here)
- Add the library “BindableCombine” to your target(s)

Or in `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/willsas/BindableCombine.git", from: "0.1.0")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "BindableCombine", package: "BindableCombine")
        ]
    )
]
