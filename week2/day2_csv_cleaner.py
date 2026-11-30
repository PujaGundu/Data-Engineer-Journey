import csv
with open("week2/students.csv",newline = '') as file:
    reader = csv.DictReader(file)
    for row in reader:
        print(row)
        print(type(row['score']))

import csv

cleaned_rows = []

with open("week2/students.csv", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        score = float(row["score"])
        cleaned_row = {
            "name": row["name"].strip().title(),
            "score": score,
            "passed": score >= 60,
        }
        cleaned_rows.append(cleaned_row)

print(cleaned_rows)

with open("week2/cleaned_students.csv", "w", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=["name", "score", "passed"])
    writer.writeheader()
    writer.writerows(cleaned_rows)

    import json
    with open("week2/students.json", "w") as json_file:
        json.dump(cleaned_rows, json_file, indent=2)
    with open("week2/students.json", "r") as json_file:
        loaded_data = json.load(json_file)
    print(cleaned_rows)
    print(type(cleaned_rows))

import venv
python3 -m venv .venv