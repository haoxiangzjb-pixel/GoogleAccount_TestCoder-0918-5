# Using `match` in Rust with Enums

Here's an example of how to use `match` in Rust to handle different values of an enum:

```rust
#[derive(Debug)]
enum Status {
    Success,
    Error(String),
    Pending,
    Warning { message: String, code: i32 },
}

fn handle_status(status: Status) -> String {
    match status {
        Status::Success => "Operation completed successfully!".to_string(),
        Status::Error(msg) => format!("Error occurred: {}", msg),
        Status::Pending => "Operation is still pending...".to_string(),
        Status::Warning { message, code } => format!("Warning: {} (Code: {})", message, code),
    }
}

fn main() {
    let statuses = vec![
        Status::Success,
        Status::Error("Connection failed".to_string()),
        Status::Pending,
        Status::Warning {
            message: "Low disk space".to_string(),
            code: 4096,
        },
    ];

    for (i, status) in statuses.iter().enumerate() {
        let result = handle_status(status.clone());
        println!("Case {}: {:?}", i + 1, status);
        println!("Result: {}", result);
        println!();
    }
}
```

## Key Points:

1. **Enum Definition**: The `enum` keyword defines a type that can have multiple variants, each potentially with different data.
2. **Match Expression**: The `match` expression allows handling each variant of the enum with different code.
3. **Pattern Matching**: Each arm of the match corresponds to a variant of the enum, and can extract data from it.
4. **Exhaustiveness**: Rust ensures that all possible enum variants are handled in the match expression.

## File Generation:

In the complete program, the output would be saved to a file with a random name generated using:

```rust
use std::time::{SystemTime, UNIX_EPOCH};

fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("output_{}.txt", now.as_nanos())
}
```

This uses the current timestamp to generate a unique filename.