# CoreNetwork

A lightweight Swift Package for networking, built with async/await.

## Overview

CoreNetwork provides a simple protocol-based networking layer using `URLSession` and Swift concurrency.

## Installation

Add this package to your project via Swift Package Manager:

```swift
dependencies: [
    .package(url: "git@github.com:Alesh14/ModularApp-Core-Network.git", branch: "master")
]
```

## Usage

```swift
import CoreNetwork

let client = NetworkClient()
let data = try await client.request(endpoint: .users)
```

## API Endpoints

| Endpoint    | URL                                              |
|-------------|--------------------------------------------------|
| `.users`    | `https://jsonplaceholder.typicode.com/users`     |
| `.posts`    | `https://jsonplaceholder.typicode.com/posts`     |
| `.comments` | `https://jsonplaceholder.typicode.com/comments`  |

## Requirements

- Swift 5.9+
- iOS 15+ / macOS 12+
