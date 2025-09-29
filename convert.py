# convert.py
import nbformat
from nbconvert import PythonExporter

with open("exercises.ipynb", "r", encoding="utf-8") as f:
    nb = nbformat.read(f, as_version=4)

exporter = PythonExporter()
source, _ = exporter.from_notebook_node(nb)

with open("exercises_dirty.py", "w", encoding="utf-8") as f:
    f.write(source)

print("Конвертация завершена: exercises_dirty.py создан")