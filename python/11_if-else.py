# If-else to verify age
age = int(input("Enter age: "))

if age < 18:
    category = "Minor"
elif age >= 18 and age <= 50:
    category = "Adult"
else:
    age = "Old"

print(f"Status = {category}")