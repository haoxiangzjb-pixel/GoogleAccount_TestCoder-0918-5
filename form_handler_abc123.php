<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Очищаем и получаем данные из формы
    $name = htmlspecialchars($_POST["name"]);
    $email = htmlspecialchars($_POST["email"]);

    // Здесь можно добавить дополнительную валидацию данных

    // Пример сохранения данных в файл
    $data = "Имя: " . $name . " | Email: " . $email . " | Время: " . date("Y-m-d H:i:s") . "\n";
    file_put_contents("form_data.txt", $data, FILE_APPEND | LOCK_EX);

    // Отправляем ответ пользователю
    echo "Спасибо, $name! Ваши данные успешно отправлены.";
} else {
    // Если запрос не POST, перенаправляем на главную страницу или показываем сообщение
    header("Location: index.html");
    exit();
}
?>