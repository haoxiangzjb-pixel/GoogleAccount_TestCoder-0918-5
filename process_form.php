<?php
/**
 * Скрипт обработки формы с сохранением данных в файл со случайным именем
 */

// Обработка только POST запросов
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    
    // Получаем данные из формы
    $formData = $_POST;
    
    // Генерируем случайное имя файла
    $randomName = uniqid('form_', true) . '_' . bin2hex(random_bytes(4));
    $filename = $randomName . '.txt';
    
    // Директория для сохранения файлов
    $uploadDir = __DIR__ . '/uploads/';
    
    // Создаем директорию, если она не существует
    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0755, true);
    }
    
    // Полный путь к файлу
    $filePath = $uploadDir . $filename;
    
    // Форматируем данные для записи
    $content = "Дата: " . date('Y-m-d H:i:s') . "\n";
    $content .= "IP адрес: " . ($_SERVER['REMOTE_ADDR'] ?? 'unknown') . "\n";
    $content .= "Данные формы:\n";
    $content .= str_repeat('-', 40) . "\n";
    
    foreach ($formData as $key => $value) {
        // Очищаем данные от потенциально опасных символов
        $cleanKey = htmlspecialchars($key, ENT_QUOTES, 'UTF-8');
        $cleanValue = is_array($value) ? implode(', ', $value) : htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        $content .= "$cleanKey: $cleanValue\n";
    }
    
    // Сохраняем данные в файл
    if (file_put_contents($filePath, $content)) {
        // Успешное сохранение
        $response = [
            'success' => true,
            'message' => 'Данные успешно сохранены',
            'filename' => $filename
        ];
        
        // Возвращаем ответ в формате JSON или перенаправляем
        if (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) && 
            strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) === 'xmlhttprequest') {
            header('Content-Type: application/json');
            echo json_encode($response, JSON_UNESCAPED_UNICODE);
        } else {
            // Для обычных запросов можно перенаправить или вывести сообщение
            echo "<h1>Форма успешно отправлена!</h1>";
            echo "<p>Данные сохранены в файл: <strong>$filename</strong></p>";
            echo "<a href='index.html'>Вернуться назад</a>";
        }
        exit;
    } else {
        // Ошибка сохранения
        $response = [
            'success' => false,
            'message' => 'Ошибка при сохранении данных'
        ];
        
        if (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) && 
            strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) === 'xmlhttprequest') {
            header('Content-Type: application/json');
            http_response_code(500);
            echo json_encode($response, JSON_UNESCAPED_UNICODE);
        } else {
            echo "<h1>Ошибка!</h1>";
            echo "<p>Не удалось сохранить данные формы.</p>";
            echo "<a href='javascript:history.back()'>Вернуться назад</a>";
        }
        exit;
    }
}

// Если запрос не POST, показываем форму
?>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Форма обратной связи</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"],
        input[type="email"],
        textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        textarea {
            height: 120px;
            resize: vertical;
        }
        button {
            width: 100%;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h1>Форма обратной связи</h1>
        <form method="POST" action="">
            <div class="form-group">
                <label for="name">Имя:</label>
                <input type="text" id="name" name="name" required placeholder="Введите ваше имя">
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required placeholder="example@mail.ru">
            </div>
            
            <div class="form-group">
                <label for="phone">Телефон:</label>
                <input type="text" id="phone" name="phone" placeholder="+7 (999) 000-00-00">
            </div>
            
            <div class="form-group">
                <label for="message">Сообщение:</label>
                <textarea id="message" name="message" required placeholder="Введите ваше сообщение"></textarea>
            </div>
            
            <button type="submit">Отправить</button>
        </form>
    </div>
</body>
</html>
