<?php
/**
 * Form Handler Script
 * This script processes form submissions and saves the data.
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the file where form data will be stored
$dataFile = 'form_submissions.txt';

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted using POST method
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Collect and sanitize form data
    $formData = [];
    
    // Process all fields in the POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = sanitizeInput(is_array($value) ? implode(', ', $value) : $value);
    }
    
    // Add timestamp to the form data
    $formData['timestamp'] = date('Y-m-d H:i:s');
    
    // Convert form data to JSON string
    $jsonString = json_encode($formData, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
    
    // Save the form data to file
    $result = file_put_contents($dataFile, $jsonString . "\n" . str_repeat('-', 50) . "\n", FILE_APPEND | LOCK_EX);
    
    if ($result !== false) {
        // Success response
        $message = "Form submitted successfully!";
        $messageType = "success";
    } else {
        // Error response
        $message = "Error saving form data.";
        $messageType = "error";
    }
} else {
    // If not a POST request, show the form
    $message = "";
    $messageType = "";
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
            margin: 0 auto;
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
        input, textarea, select {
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
    <h1>Form Handler Example</h1>
    
    <?php if ($message): ?>
        <div class="message <?php echo $messageType; ?>">
            <?php echo $message; ?>
        </div>
    <?php endif; ?>
    
    <form method="POST" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
        </div>
        
        <div class="form-group">
            <label for="subject">Subject:</label>
            <input type="text" id="subject" name="subject">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required></textarea>
        </div>
        
        <div class="form-group">
            <label for="age">Age:</label>
            <select id="age" name="age">
                <option value="">Select Age Group</option>
                <option value="under18">Under 18</option>
                <option value="18-25">18-25</option>
                <option value="26-35">26-35</option>
                <option value="36-50">36-50</option>
                <option value="over50">Over 50</option>
            </select>
        </div>
        
        <button type="submit">Submit Form</button>
    </form>
    
    <h2>Form Processing Information</h2>
    <p>This script handles form submissions and saves the data to a text file. When a form is submitted via POST, the data is sanitized and stored in JSON format in the <code><?php echo $dataFile; ?></code> file.</p>
</body>
</html>