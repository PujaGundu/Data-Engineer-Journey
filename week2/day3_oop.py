class Student:
    def __init__(self, name, score):
        self.name = name
        self.score = score

    def passed(self):
        return self.score >= 60

puja = Student("Puja", 80)
ravi = Student("Ravi", 45)
print(puja.name)
print(puja.passed())
print(ravi.passed())

import csv
import json

class CsvCleaner:
    def __init__(self, input_path, output_csv, output_json):
        self.input_path = input_path
        self.output_csv = output_csv
        self.output_json = output_json
        self.cleaned_rows = []

    def read_and_clean(self):
        with open(self.input_path, newline="") as file:
            reader = csv.DictReader(file)
            for row in reader:
                score = float(row["score"])
                cleaned_row = {
                    "name": row["name"].strip().title(),
                    "score": score,
                    "passed": score >= 60,
                }
                self.cleaned_rows.append(cleaned_row)

    def write_csv(self):
        with open(self.output_csv, "w", newline="") as file:
            writer = csv.DictWriter(file, fieldnames=["name", "score", "passed"])
            writer.writeheader()
            writer.writerows(self.cleaned_rows)

    def write_json(self):
        with open(self.output_json, "w") as file:
            json.dump(self.cleaned_rows, file, indent=2)

cleaner = CsvCleaner("week2/students.csv", "week2/cleaned_students.csv", "week2/students.json")
cleaner.read_and_clean()
cleaner.write_csv()
cleaner.write_json()
print(cleaner.cleaned_rows)

class GraduateStudent(Student):
    def __init__(self, name, score, thesis):
        super().__init__(name, score)
        self.thesis = thesis

meena = GraduateStudent("Meena", 90, "Data pipelines")
print(meena.name)
print(meena.passed())
print(meena.thesis)