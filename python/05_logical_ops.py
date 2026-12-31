# Initialize values of variables b1 and b2 with numbers so that b3 evaluates to True.
a1 = 5
a2 = 10

# This line checks if b1 * b2 is greater than b1 + b2
a3 = (a1 * a2) > (a1 + a2)

# Don't change the line below
print(f"a3 = {a3}")

# Replace the values with booleans
a = True
b = False
c = False

# This line checks if (a or b) and not c is True
result = (a or b) and not c

print(f"result = {result}")

# Check validation
age = 18
has_license = True

result = age >= 18 and has_license
print("Eligible to drive:" ,result)