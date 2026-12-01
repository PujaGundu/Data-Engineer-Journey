class Student:
    def __init__(self, name: str, score: float) -> None:
        self.name = name
        self.score = score

    def passed(self) -> bool:
        return self.score >= 60

puja = Student("Puja", 80)
ravi = Student("Ravi", 45)
print(puja.name)
print(puja.passed())
print(ravi.passed())

import csv
import json
import logging
logging.basicConfig(filename="week2/cleaner.log", level=logging.INFO, format="%(levelname)s: %(message)s")
class InvalidScoreError(Exception):
    pass
class CsvCleaner:
    def __init__(self, input_path: str, output_csv: str, output_json: str) -> None:
        self.input_path = input_path
        self.output_csv = output_csv
        self.output_json = output_json
        self.cleaned_rows = []

    def read_and_clean(self) -> None:
        with open(self.input_path, newline="") as file:
            reader = csv.DictReader(file)
            for row in reader:
                try:
                    score = float(row["score"])
                    if score < 0 or score > 100:
                        raise InvalidScoreError(f"Invalid score: {score}")
                    row["score"] = score
                    row["passed"] = score >= 60
                    self.cleaned_rows.append(row)
                except (ValueError, InvalidScoreError) as e:
                    logging.warning("Skipped bad row: %s", row)
                    continue
                finally:
                    logging.info("Finished checking row: %s", row["name"])
                
    def write_csv(self) -> None:
        with open(self.output_csv, "w", newline="") as file:
            writer = csv.DictWriter(file, fieldnames=["name", "score", "passed"])
            writer.writeheader()
            writer.writerows(self.cleaned_rows)

    def write_json(self) -> None:
        with open(self.output_json, "w") as file:
            json.dump(self.cleaned_rows, file, indent=2)

cleaner = CsvCleaner("week2/messy_students.csv", "week2/cleaned_students.csv", "week2/students.json")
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


cleaner = CsvCleaner("week2/students.csv", "week2/cleaned_students.csv", "week2/students.json")