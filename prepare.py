# prepare.py
import os

input_file = "exercises_dirty.py"
output_file = "exercises.py"

if not os.path.exists(input_file):
    print(f"Файл {input_file} не найден")
    exit(1)

with open(input_file, "r", encoding="utf-8") as f:
    lines = f.readlines()

filtered_lines = []
for line in lines:
    stripped = line.strip()
    if stripped == "" or stripped.startswith("#"):
        continue
    if "get_ipython()" in line or ".run_line_magic" in line:
        continue
    if "input(" in line or "input (" in line:
        continue
    filtered_lines.append(line)

with open(output_file, "w", encoding="utf-8") as f:
    f.writelines(filtered_lines)

print(f"Файл {output_file} создан")