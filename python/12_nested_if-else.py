# Nested if-else

age = int(input("Enter your age: "))
has_license = input("Do you have license? (yes/no): ").strip().lower() == "yes"
drive =""

if age >=18 and has_license:
    drive = "You can drive"
else:
    if age <18:
        drive = "You are underage!"
    else:
        drive = "Apply for license first!"

print(drive)
