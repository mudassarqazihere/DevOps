# Initialize three variables
n1 = int(input("Enter first number: "))
n2 = int(input("Enter second number: "))
op = input("Enter the operator: ")
result = None

if op == '+':
    result = n1 + n2
elif op == '-':
    result = n1 - n2
elif op == '/':
    result = n1 / n2
elif op == '*':
    result = n1 * n2

print(f"Result: = {result}")