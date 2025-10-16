<?php
// Form processing script
$processed = false;
$message = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and validate input
    $name = isset($_POST['name']) ? trim(strip_tags($_POST['name'])) : '';
    $email = isset($_POST['email']) ? trim(strip_tags($_POST['email'])) : '';
    $message_input = isset($_POST['message']) ? trim(strip_tags($_POST['message'])) : '';

    // Basic validation
    if (empty($name) || empty($email) || empty($message_input)) {
        $message = 'All fields are required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $message = 'Invalid email format.';
    } else {
        // Save form data to a file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message_input,
            'timestamp' => date('Y-m-d H:i:s')
        ];

        $log_file = 'form_submissions.txt';
        $entry = json_encode($data) . "\n";
        
        if (file_put_contents($log_file, $entry, FILE_APPEND | LOCK_EX)) {
            $message = 'Form submitted successfully!';
            $processed = true;
            
            // Clear form values after successful submission
            $name = $email = $message_input = '';
        } else {
            $message = 'Error saving form data.';
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .message {
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 4px;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if ($message): ?>
        <div class="message <?php echo $processed ? 'success' : 'error'; ?>">
            <?php echo htmlspecialchars($message); ?>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? htmlspecialchars($name) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? htmlspecialchars($email) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required><?php echo isset($message_input) ? htmlspecialchars($message_input) : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <h2>Form Submission Log</h2>
    <p>This script saves form submissions to a text file named "form_submissions.txt".</p>
</body>
</html>