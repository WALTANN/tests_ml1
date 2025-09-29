@echo off
echo Установка Jupyter (если ещё не установлен)...
py -m pip install jupyter
py -m pip install --upgrade jupyter 

echo Установка pytest (если ещё не установлен)...
py -m pip install pytest 

echo Конвертация ноутбука в Python-файл...
py convert.py
if %errorlevel% neq 0 (
    echo Ошибка при выполнении prepare.py
    pause
    exit /b 1
)

echo Запуск prepare.py для очистки кода...
py prepare.py
if %errorlevel% neq 0 (
    echo Ошибка при выполнении prepare.py
    pause
    exit /b 1
)

echo Запуск тестов...
py -m pytest -s jupyter_tests.py

echo.
echo Готово!
pause