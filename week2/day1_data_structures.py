numbers = [2,4,6]
doubled = [number * 2 for number in numbers]
print(doubled)

num = [1,2,3,4]
squares = [square **2 for square in num]
print(squares)

scores = [30,65,80,40,100]
passing = []
for score in scores:
    if score >= 60:
        passing.append(score)
print(passing)

scores =[30,65,80,40,100]
passing = [score for score in scores if score >= 60]
print(passing)

students = [
    {"name" :"Puja", "score": 80},
    {"name" :"Ravi","score":45},
    {"name" :"Meena","score":90},
]
passing_names = [student["name"] for student in students if student["score"]>= 60]
names = [student["name"] for student in students]
print(names)
print(passing_names)
students = [
    {"name":"Puja","marks":{"math":80,"sql":90}},
    {"name":"Ravi","marks":{"math": 50,"sql": 70}},
    {"name":"Meeena","marks":{"math":95,"sql":85}},
]
sql_marks = [student["marks"]["sql"] for student in students]
print(sql_marks)
subjects = ("math","sql")
print(subjects)
average_marks = [sum(student["marks"].values()) / len(student["marks"]) for student in students]
print(average_marks)
