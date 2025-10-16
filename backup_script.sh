#!/bin/bash

# Проверяем, передан ли аргумент (имя файла для резервного копирования)
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

SOURCE_FILE="$1"

# Проверяем, существует ли файл
if [ ! -f "$SOURCE_FILE" ]; then
    echo "Ошибка: файл $SOURCE_FILE не существует."
    exit 1
fi

# Генерируем случайное имя файла для резервной копии
BACKUP_NAME="/workspace/backup_$(date +%s%N).tmp"

# Создаем резервную копию
cp "$SOURCE_FILE" "$BACKUP_NAME"

echo "Резервная копия файла $SOURCE_FILE создана с именем $BACKUP_NAME"