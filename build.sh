#!/bin/bash
echo "Обновляю код из GitHub..."
git pull origin main 2>/dev/null || git pull origin master 2>/dev/null

echo "Создаю папку для сборки..."
mkdir -p build && cd build

echo "Собираю проект..."
cmake ..
make

echo "Запускаю программу:"
./hello
