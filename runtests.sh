#!/bin/bash

echo "Установка Jupyter (если ещё не установлен)..."
python3 -m pip install jupyter 

echo "Установка pytest (если ещё не установлен)..."
python3 -m pip install pytest 

echo "Запуск convert.py для очистки кода..."
python3 convert.py
if [ $? -ne 0 ]; then
    echo "Ошибка при выполнении convert.py"
    exit 1
fi

echo "Запуск prepare.py для очистки кода..."
python3 prepare.py
if [ $? -ne 0 ]; then
    echo "Ошибка при выполнении prepare.py"
    exit 1
fi

echo "Запуск тестов..."
python3 -m pytest -s jupyter_tests.py

echo
echo "Готово!"