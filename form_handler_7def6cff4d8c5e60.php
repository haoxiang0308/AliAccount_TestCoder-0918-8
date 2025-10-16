<?php
// Обработка формы и сохранение в файл
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $formData = [];
    foreach ($_POST as $key => $value) {
        $formData[$key] = is_array($value) ? implode(', ', $value) : $value;
    }

    // Формируем строку для записи в файл
    $logEntry = date('Y-m-d H:i:s') . " - Form Data: " . json_encode($formData) . "\n";

    // Имя файла для сохранения данных формы
    $filename = 'form_data.log';

    // Открываем файл для добавления данных
    $file = fopen($filename, 'a');

    // Проверяем, удалось ли открыть файл
    if ($file) {
        // Записываем данные в файл
        fwrite($file, $logEntry);
        
        // Закрываем файл
        fclose($file);
        
        // Возвращаем сообщение об успешной обработке
        echo "Данные формы успешно сохранены.";
    } else {
        // Возвращаем сообщение об ошибке
        echo "Ошибка: не удалось открыть файл для записи.";
    }
} else {
    // Если запрос не POST, возвращаем форму для тестирования
    echo '
    <html>
    <head>
        <title>Тестовая форма</title>
    </head>
    <body>
        <h2>Тестовая форма</h2>
        <form method="post" action="">
            <p>
                <label>Имя: <input type="text" name="name" required></label>
            </p>
            <p>
                <label>Email: <input type="email" name="email" required></label>
            </p>
            <p>
                <label>Сообщение: <textarea name="message"></textarea></label>
            </p>
            <p>
                <input type="submit" value="Отправить">
            </p>
        </form>
    </body>
    </html>
    ';
}
?>