@echo off
echo Установка Jupyter (если ещё не установлен)...
python -m pip install jupyter
python -m pip install --upgrade jupyter 

echo Установка pytest (если ещё не установлен)...
python -m pip install pytest 

echo Конвертация ноутбука в Python-файл...
python convert.py
if %errorlevel% neq 0 (
    echo Ошибка при выполнении prepare.py
    pause
    exit /b 1
)

echo Запуск prepare.py для очистки кода...
python prepare.py
if %errorlevel% neq 0 (
    echo Ошибка при выполнении prepare.py
    pause
    exit /b 1
)

echo Запуск тестов...
python -m pytest -s jupyter_tests.py

echo.
echo Готово!
pause