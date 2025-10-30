// Define an enum to demonstrate pattern matching
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Function that uses match to handle different enum variants
fn handle_message(msg: Message) -> String {
    match msg {
        Message::Quit => {
            "Received Quit message".to_string()
        }
        Message::Move { x, y } => {
            format!("Moving to position ({}, {})", x, y)
        }
        Message::Write(text) => {
            format!("Writing text: '{}'", text)
        }
        Message::ChangeColor(r, g, b) => {
            format!("Changing color to RGB({}, {}, {})", r, g, b)
        }
    }
}

fn main() {
    // Create examples of each enum variant
    let messages = vec![
        Message::Quit,
        Message::Move { x: 10, y: 20 },
        Message::Write("Hello, Rust!".to_string()),
        Message::ChangeColor(255, 128, 0),
    ];

    println!("Pattern Matching Examples:");
    println!("========================");
    
    for (i, msg) in messages.iter().enumerate() {
        println!("Example {}:", i + 1);
        println!("  Input: {:?}", msg);
        println!("  Output: {}", handle_message(msg.clone()));
        println!();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_quit_message() {
        let msg = Message::Quit;
        assert_eq!(handle_message(msg), "Received Quit message");
    }

    #[test]
    fn test_move_message() {
        let msg = Message::Move { x: 5, y: 10 };
        assert_eq!(handle_message(msg), "Moving to position (5, 10)");
    }

    #[test]
    fn test_write_message() {
        let msg = Message::Write("Test".to_string());
        assert_eq!(handle_message(msg), "Writing text: 'Test'");
    }

    #[test]
    fn test_change_color_message() {
        let msg = Message::ChangeColor(255, 0, 128);
        assert_eq!(handle_message(msg), "Changing color to RGB(255, 0, 128)");
    }
}