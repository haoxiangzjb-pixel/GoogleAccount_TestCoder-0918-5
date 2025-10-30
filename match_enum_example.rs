use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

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

fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("output_{}.txt", now.as_nanos())
}

fn main() {
    // Create different enum values to demonstrate match
    let statuses = vec![
        Status::Success,
        Status::Error("Connection failed".to_string()),
        Status::Pending,
        Status::Warning {
            message: "Low disk space".to_string(),
            code: 4096,
        },
    ];

    // Process each status and collect results
    let mut output = String::new();
    output.push_str("Rust Match Enum Example Output\n");
    output.push_str("=============================\n\n");

    for (i, status) in statuses.iter().enumerate() {
        let result = handle_status(status.clone());
        output.push_str(&format!("Case {}: {:?}\n", i + 1, status));
        output.push_str(&format!("Result: {}\n\n", result));
    }

    // Generate a random filename based on current timestamp
    let filename = generate_random_filename();
    
    // Write the output to the file
    let mut file = File::create(&filename).expect("Could not create file");
    file.write_all(output.as_bytes()).expect("Could not write to file");
    
    println!("Output saved to file: {}", filename);
    println!("{}", output);
}