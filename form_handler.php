<?php
/**
 * Скрипт обработки формы и сохранения данных в файл с случайным именем
 */

// Проверяем, что запрос является POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo "Метод не разрешен. Используйте POST.";
    exit;
}

// Получаем данные из формы
$data = [
    'timestamp' => date('Y-m-d H:i:s'),
    'ip_address' => $_SERVER['REMOTE_ADDR'] ?? 'unknown',
    'data' => $_POST
];

// Генерируем случайное имя файла
$random_name = bin2hex(random_bytes(16)) . '.txt';
$file_path = __DIR__ . '/uploads/' . $random_name;

// Проверяем, существует ли директория uploads, если нет - создаем её
$upload_dir = __DIR__ . '/uploads/';
if (!is_dir($upload_dir)) {
    if (!mkdir($upload_dir, 0755, true)) {
        http_response_code(500);
        echo "Ошибка при создании директории uploads.";
        exit;
    }
}

// Преобразуем данные в строку JSON
$json_data = json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);

// Сохраняем в файл
if (file_put_contents($file_path, $json_data) !== false) {
    echo "Данные успешно сохранены в файл: " . $random_name;
} else {
    http_response_code(500);
    echo "Ошибка при сохранении данных в файл.";
}
